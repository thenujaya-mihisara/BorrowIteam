package model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "borrow")
public class BorrowRecord {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(name="student_name", nullable=false)
    private String studentName;

    @Column(name="item_name", nullable=false)
    private String itemName;

    @Column(name="borrow_date", nullable=false)
    private LocalDate borrowDate;

    @Column(name="return_date")
    private LocalDate returnDate;

    @Column(name="status", nullable=false)
    private String status;

    public BorrowRecord() {}

    public BorrowRecord(String studentName, String itemName, LocalDate borrowDate, LocalDate returnDate, String status) {
        this.studentName = studentName;
        this.itemName = itemName;
        this.borrowDate = borrowDate;
        this.returnDate = returnDate;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getStudentName() {
        return studentName;
    }

    public void setStudentName(String studentName) {
        this.studentName = studentName;
    }

    public String getItemName() {
        return itemName;
    }

    public void setItemName(String itemName) {
        this.itemName = itemName;
    }

    public LocalDate getBorrowDate() {
        return borrowDate;
    }

    public void setBorrowDate(LocalDate borrowDate) {
        this.borrowDate = borrowDate;
    }

    public LocalDate getReturnDate() {
        return returnDate;
    }

    public void setReturnDate(LocalDate returnDate) {
        this.returnDate = returnDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}

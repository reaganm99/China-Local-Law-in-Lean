import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第十九条（节选）　经营性公共停车场应当依法领取营业执照，并在停车场投入使用五日前向城市管理部门备案。
并列行为核对
-/
def check_abb0fd635a27_19 : Rule := ⟨"经营性公共停车场", "依法领取营业执照", .none, "在停车场投入使用五日前向城市管理部门备案"⟩
theorem rule_abb0fd635a27_19 (e : Evidence) :
    review check_abb0fd635a27_19 e = .met ↔ fulfilled check_abb0fd635a27_19 e :=
  met_iff check_abb0fd635a27_19 e
example : tests check_abb0fd635a27_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第三十二条（节选）　地下管线测绘成果应当真实、准确、完整，并符合国家、省有关标准。
并列行为核对
-/
def check_519bd1f33e7f_32 : Rule := ⟨"地下管线测绘成果", "真实、准确、完整", .none, "符合国家、省有关标准"⟩
theorem rule_519bd1f33e7f_32 (e : Evidence) :
    review check_519bd1f33e7f_32 e = .met ↔ fulfilled check_519bd1f33e7f_32 e :=
  met_iff check_519bd1f33e7f_32 e
example : tests check_519bd1f33e7f_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第九条（节选）　市、县（区）自然资源主管部门应当会同有关部门，根据国家有关规定组织开展湿地资源调查评价工作，并按照要求将调查结果纳入省湿地资源数据库。
并列行为核对
-/
def check_bfc91567ae57_9 : Rule := ⟨"市、县（区）自然资源主管部门", "会同有关部门，根据国家有关规定组织开展湿地资源调查评价工作", .none, "按照要求将调查结果纳入省湿地资源数据库"⟩
theorem rule_bfc91567ae57_9 (e : Evidence) :
    review check_bfc91567ae57_9 e = .met ↔ fulfilled check_bfc91567ae57_9 e :=
  met_iff check_bfc91567ae57_9 e
example : tests check_bfc91567ae57_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第九条（节选）　县（区）人民政府应当结合当地群众生产生活习惯，充分听取乡（镇）人民政府、街道办事处、当地群众等方面的意见，制定并公布限烧区秸秆烧除工作方案，
并列行为核对
-/
def check_fff945b99c09_9 : Rule := ⟨"县（区）人民政府", "结合当地群众生产生活习惯，充分听取乡（镇）人民政府、街道办事处、当地群众等方面的意见，制定", .none, "公布限烧区秸秆烧除工作方案"⟩
theorem rule_fff945b99c09_9 (e : Evidence) :
    review check_fff945b99c09_9 e = .met ↔ fulfilled check_fff945b99c09_9 e :=
  met_iff check_fff945b99c09_9 e
example : tests check_fff945b99c09_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第四十七条（节选）　列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，
并列行为核对
-/
def check_905f717b5231_47 : Rule := ⟨"列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_905f717b5231_47 (e : Evidence) :
    review check_905f717b5231_47 e = .met ↔ fulfilled check_905f717b5231_47 e :=
  met_iff check_905f717b5231_47 e
example : tests check_905f717b5231_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第十一条（节选）　红色文化遗址的维护修缮费用由保护责任人承担，修缮方案应当按照管理权限报县级以上人民政府文化和旅游主管部门、退役军人事务主管部门批准，并在其指导下进行设计、修缮和修复。
并列行为核对
-/
def check_53e49207fe77_11 : Rule := ⟨"红色文化遗址的维护修缮费用由保护责任人承担，修缮方案", "按照管理权限报县级以上人民政府文化和旅游主管部门、退役军人事务主管部门批准", .none, "在其指导下进行设计、修缮和修复"⟩
theorem rule_53e49207fe77_11 (e : Evidence) :
    review check_53e49207fe77_11 e = .met ↔ fulfilled check_53e49207fe77_11 e :=
  met_iff check_53e49207fe77_11 e
example : tests check_53e49207fe77_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第七条（节选）　保护资金必须专款专用，并接受财政、审计等相关部门和社会的监督。
并列行为核对
-/
def check_cea88217bc4f_7 : Rule := ⟨"保护资金", "专款专用", .none, "接受财政、审计等相关部门和社会的监督"⟩
theorem rule_cea88217bc4f_7 (e : Evidence) :
    review check_cea88217bc4f_7 e = .met ↔ fulfilled check_cea88217bc4f_7 e :=
  met_iff check_cea88217bc4f_7 e
example : tests check_cea88217bc4f_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第三十四条（节选）　管线单位废弃地下管线，应当征求地下管线行业主管部门意见，并报自然资源、城建档案管理、城市管理等主管部门备案。
并列行为核对
-/
def check_aff1c7d77bbf_34 : Rule := ⟨"管线单位废弃地下管线，", "征求地下管线行业主管部门意见", .none, "报自然资源、城建档案管理、城市管理等主管部门备案"⟩
theorem rule_aff1c7d77bbf_34 (e : Evidence) :
    review check_aff1c7d77bbf_34 e = .met ↔ fulfilled check_aff1c7d77bbf_34 e :=
  met_iff check_aff1c7d77bbf_34 e
example : tests check_aff1c7d77bbf_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第四十五条（节选）　列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_89df44f09412_45 : Rule := ⟨"列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_89df44f09412_45 (e : Evidence) :
    review check_89df44f09412_45 e = .met ↔ fulfilled check_89df44f09412_45 e :=
  met_iff check_89df44f09412_45 e
example : tests check_89df44f09412_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

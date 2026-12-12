import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第二十一条（节选）　市、县级人民政府应当统筹推进保护规划的组织实施，对下级政府及有关部门规划实施情况进行监督检查，并定期进行评估，
并列时效核对
-/
def check_58cdca8ade8f_21 : Rule := ⟨"市、县级人民政府", "统筹推进保护规划的组织实施，对下级政府及有关部门规划实施情况进行监督检查", .timing "定期", "进行评估"⟩
theorem rule_58cdca8ade8f_21 (e : Evidence) :
    review check_58cdca8ade8f_21 e = .met ↔ fulfilled check_58cdca8ade8f_21 e :=
  met_iff check_58cdca8ade8f_21 e
example : tests check_58cdca8ade8f_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第二十条（节选）　经营者应当按备案的时间、地点和范围从事有关经营活动，并负责经营范围内的环境卫生。
并列行为核对
-/
def check_85481e54e05b_20 : Rule := ⟨"经营者", "按备案的时间、地点和范围从事有关经营活动", .none, "负责经营范围内的环境卫生"⟩
theorem rule_85481e54e05b_20 (e : Evidence) :
    review check_85481e54e05b_20 e = .met ↔ fulfilled check_85481e54e05b_20 e :=
  met_iff check_85481e54e05b_20 e
example : tests check_85481e54e05b_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第三十九条（节选）　河道沿岸应当设置垃圾箱等公共环境卫生设施，并定期进行保养、维修、更新，
并列时效核对
-/
def check_85481e54e05b_39 : Rule := ⟨"河道沿岸", "设置垃圾箱等公共环境卫生设施", .timing "定期", "进行保养、维修、更新"⟩
theorem rule_85481e54e05b_39 (e : Evidence) :
    review check_85481e54e05b_39 e = .met ↔ fulfilled check_85481e54e05b_39 e :=
  met_iff check_85481e54e05b_39 e
example : tests check_85481e54e05b_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第四十条（节选）　从事车辆清洗、维修经营活动，应当在室内进行，并保持场所整洁，
并列行为核对
-/
def check_85481e54e05b_40 : Rule := ⟨"从事车辆清洗、维修经营活动，", "在室内进行", .none, "保持场所整洁"⟩
theorem rule_85481e54e05b_40 (e : Evidence) :
    review check_85481e54e05b_40 e = .met ↔ fulfilled check_85481e54e05b_40 e :=
  met_iff check_85481e54e05b_40 e
example : tests check_85481e54e05b_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第十七条（节选）　市、县级人民政府应当制定生态环境修复治理方案并组织实施。
并列行为核对
-/
def check_78435a9a53f3_17 : Rule := ⟨"市、县级人民政府", "制定生态环境修复治理方案", .none, "组织实施"⟩
theorem rule_78435a9a53f3_17 (e : Evidence) :
    review check_78435a9a53f3_17 e = .met ↔ fulfilled check_78435a9a53f3_17 e :=
  met_iff check_78435a9a53f3_17 e
example : tests check_78435a9a53f3_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

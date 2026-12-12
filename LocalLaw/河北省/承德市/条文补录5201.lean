import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第十八条（节选）　特种设备的作业人员，应当按照国家有关规定参加安全作业培训，取得专业资格证书后方可上岗。
单类引用要求核对
-/
def check_6c421be4ed2c_18 : Rule :=
  ⟨"特种设备的作业人员，应当", "按照国家有关规定", .national, none, "参加安全作业培训，取得专业资格证书后方可上岗"⟩
theorem rule_6c421be4ed2c_18 (e : Evidence) :
    review check_6c421be4ed2c_18 e = .conforms ↔ aligned check_6c421be4ed2c_18 e :=
  aligned_iff check_6c421be4ed2c_18 e
example : tests check_6c421be4ed2c_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第八条（节选）　对在非物质文化遗产保护与利用工作中做出突出贡献的组织和个人，按照国家有关规定予以表彰、奖励。
单类引用要求核对
-/
def check_e1996166b936_8 : Rule :=
  ⟨"对在非物质文化遗产保护与利用工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "予以表彰、奖励"⟩
theorem rule_e1996166b936_8 (e : Evidence) :
    review check_e1996166b936_8 e = .conforms ↔ aligned check_e1996166b936_8 e :=
  aligned_iff check_e1996166b936_8 e
example : tests check_e1996166b936_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

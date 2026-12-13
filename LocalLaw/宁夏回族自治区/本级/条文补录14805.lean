import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二十五条（节选）　县级以上地方人民政府标准化行政主管部门对消费者反映有突出问题的商品，应当及时进行标准化审查。
履行时间限定核对
-/
def check_f50ca03f939c_25 : Rule :=
  ⟨"县级以上地方人民政府标准化行政主管部门对消费者反映有突出问题的商品，应当", "进行标准化审查", .timely, none⟩
theorem rule_f50ca03f939c_25 (e : Evidence) :
    review check_f50ca03f939c_25 e = .met ↔ fulfilled check_f50ca03f939c_25 e :=
  met_iff check_f50ca03f939c_25 e
example : tests check_f50ca03f939c_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第六条（节选）　对不属于本部门职权范围的，应当及时移送有权处理的部门。
履行时间限定核对
-/
def check_26f009961dfc_6 : Rule :=
  ⟨"对不属于本部门职权范围的，应当", "移送有权处理的部门", .timely, none⟩
theorem rule_26f009961dfc_6 (e : Evidence) :
    review check_26f009961dfc_6 e = .met ↔ fulfilled check_26f009961dfc_6 e :=
  met_iff check_26f009961dfc_6 e
example : tests check_26f009961dfc_6 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第十四条（节选）　学校发现未成年学生有不良行为或者严重不良行为的，应当及时制止和纠正，
履行时间限定核对
-/
def check_73080d1649fa_14 : Rule :=
  ⟨"学校发现未成年学生有不良行为或者严重不良行为的，应当", "制止和纠正", .timely, none⟩
theorem rule_73080d1649fa_14 (e : Evidence) :
    review check_73080d1649fa_14 e = .met ↔ fulfilled check_73080d1649fa_14 e :=
  met_iff check_73080d1649fa_14 e
example : tests check_73080d1649fa_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

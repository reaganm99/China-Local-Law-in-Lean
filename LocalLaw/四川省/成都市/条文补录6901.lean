import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第十六条（节选）　依法公布的历史建筑和历史文化街区不得擅自调整、撤销。
擅自行为禁止核对
-/
def check_25e98c4a04dc_16 : Rule :=
  ⟨"依法公布的历史建筑和历史文化街区不得擅自", "", none, true, "调整、撤销"⟩
theorem rule_25e98c4a04dc_16 (e : Evidence) :
    review check_25e98c4a04dc_16 e = .triggered ↔ triggered check_25e98c4a04dc_16 e :=
  triggered_iff check_25e98c4a04dc_16 e
example : tests check_25e98c4a04dc_16 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二十二条（节选）　禁止擅自进行地下空间建设。
擅自行为禁止核对
-/
def check_0b453f2f8185_22 : Rule :=
  ⟨"禁止擅自", "", none, true, "进行地下空间建设"⟩
theorem rule_0b453f2f8185_22 (e : Evidence) :
    review check_0b453f2f8185_22 e = .triggered ↔ triggered check_0b453f2f8185_22 e :=
  triggered_iff check_0b453f2f8185_22 e
example : tests check_0b453f2f8185_22 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第二十一条（节选）　禁止擅自修缮、迁移、拆除、原址重建不可移动文物。
擅自行为禁止核对
-/
def check_188a14e6b874_21 : Rule :=
  ⟨"禁止擅自", "", none, true, "修缮、迁移、拆除、原址重建不可移动文物"⟩
theorem rule_188a14e6b874_21 (e : Evidence) :
    review check_188a14e6b874_21 e = .triggered ↔ triggered check_188a14e6b874_21 e :=
  triggered_iff check_188a14e6b874_21 e
example : tests check_188a14e6b874_21 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第八条（节选）　淘汰、报废、非法拼装的烟草专用机械和残次的滤嘴棒、烟用丝束及下脚料由市烟草专卖行政主管部门按照有关规定监督处理，其他单位和个人不得擅自销售、购买和处理。
擅自行为禁止核对
-/
def check_ccabcc784b16_8 : Rule :=
  ⟨"淘汰、报废、非法拼装的烟草专用机械和残次的滤嘴棒、烟用丝束及下脚料由市烟草专卖行政主管部门按照有关规定监督处理，其他单位和个人不得擅自", "", none, true, "销售、购买和处理"⟩
theorem rule_ccabcc784b16_8 (e : Evidence) :
    review check_ccabcc784b16_8 e = .triggered ↔ triggered check_ccabcc784b16_8 e :=
  triggered_iff check_ccabcc784b16_8 e
example : tests check_ccabcc784b16_8 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement

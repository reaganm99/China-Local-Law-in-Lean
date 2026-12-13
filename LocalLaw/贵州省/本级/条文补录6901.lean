import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第十五条（节选）　经依法划定的永久基本农田，任何单位和个人不得擅自变更。
擅自行为禁止核对
-/
def check_8fb18be3bb51_15 : Rule :=
  ⟨"经依法划定的永久基本农田，任何单位和个人不得擅自", "", none, true, "变更"⟩
theorem rule_8fb18be3bb51_15 (e : Evidence) :
    review check_8fb18be3bb51_15 e = .triggered ↔ triggered check_8fb18be3bb51_15 e :=
  triggered_iff check_8fb18be3bb51_15 e
example : tests check_8fb18be3bb51_15 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第九条（节选）　经批准的基本农田保护区规划不得擅自改变，
擅自行为禁止核对
-/
def check_a5f4787c5811_9 : Rule :=
  ⟨"经批准的基本农田保护区规划不得擅自", "", none, true, "改变"⟩
theorem rule_a5f4787c5811_9 (e : Evidence) :
    review check_a5f4787c5811_9 e = .triggered ↔ triggered check_a5f4787c5811_9 e :=
  triggered_iff check_a5f4787c5811_9 e
example : tests check_a5f4787c5811_9 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第十七条（节选）　禁止擅自生产、销售口含烟、尼古丁袋、烟膏等含有烟草、烟碱成分的涉烟产品，
擅自行为禁止核对
-/
def check_ed63417f03ac_17 : Rule :=
  ⟨"禁止擅自", "", none, true, "生产、销售口含烟、尼古丁袋、烟膏等含有烟草、烟碱成分的涉烟产品"⟩
theorem rule_ed63417f03ac_17 (e : Evidence) :
    review check_ed63417f03ac_17 e = .triggered ↔ triggered check_ed63417f03ac_17 e :=
  triggered_iff check_ed63417f03ac_17 e
example : tests check_ed63417f03ac_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement

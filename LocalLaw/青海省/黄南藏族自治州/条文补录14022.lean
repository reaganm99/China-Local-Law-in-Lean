import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第二十条（节选）　州、县（市）人民政府应当保护传统村落的下列内容：（一）历史建筑、传统建筑、传统民居等；（二）路桥涵垣、古塔碉楼、古树名木、古井名泉、溪水河道、石阶铺地、碑体石刻、碑院落墙体等；（三）整体风貌、传统格局、建筑群体、街巷空间及村落周边自然环境等；（四）文物、非物质文化遗产；（五）传统生活方式、传统节庆、传统礼仪、传统技艺等优秀民族文化和民俗文化，以及与其相关的实物和场所等；（六）其他需要保护的内容。
按项核对办理要求
-/
def check_7bc50d582a7c_20 : Rule :=
  ⟨"州、县（市）人民政府应当保护传统村落的下列内容：", .duty, ["历史建筑、传统建筑、传统民居等", "路桥涵垣、古塔碉楼、古树名木、古井名泉、溪水河道、石阶铺地、碑体石刻、碑院落墙体等", "整体风貌、传统格局、建筑群体、街巷空间及村落周边自然环境等", "文物、非物质文化遗产", "传统生活方式、传统节庆、传统礼仪、传统技艺等优秀民族文化和民俗文化，以及与其相关的实物和场所等", "其他需要保护的内容"]⟩
theorem rule_7bc50d582a7c_20 (i : Nat) (e : Evidence) :
    review check_7bc50d582a7c_20 i e = positive check_7bc50d582a7c_20.mode ↔
    e.scope check_7bc50d582a7c_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7bc50d582a7c_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7bc50d582a7c_20 i e
example : tests check_7bc50d582a7c_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

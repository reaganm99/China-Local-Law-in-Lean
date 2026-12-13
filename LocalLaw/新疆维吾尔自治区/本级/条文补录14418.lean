import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第二十九条（节选）　人民法院作出人身安全保护令后，应当及时送达申请人、被申请人，
及时办理
-/
def check_52977c5b15ff_29 : Rule := ⟨.time, "人民法院作出人身安全保护令后，", "及时", "送达申请人、被申请人"⟩
theorem rule_52977c5b15ff_29 (e : Evidence) :
    review check_52977c5b15ff_29 e = .complete ↔ fulfilled check_52977c5b15ff_29 e :=
  complete_iff check_52977c5b15ff_29 e
example : tests check_52977c5b15ff_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第三十二条（节选）　村民委员会、居民委员会、申请人和被申请人所在单位发现被申请人以上违法行为的，应当及时向人民法院报告，
及时办理
-/
def check_52977c5b15ff_32 : Rule := ⟨.time, "村民委员会、居民委员会、申请人和被申请人所在单位发现被申请人以上违法行为的，", "及时", "向人民法院报告"⟩
theorem rule_52977c5b15ff_32 (e : Evidence) :
    review check_52977c5b15ff_32 e = .complete ↔ fulfilled check_52977c5b15ff_32 e :=
  complete_iff check_52977c5b15ff_32 e
example : tests check_52977c5b15ff_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

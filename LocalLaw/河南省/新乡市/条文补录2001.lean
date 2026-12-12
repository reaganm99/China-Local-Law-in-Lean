import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第二十六条（节选）　城市水域应当符合下列要求：（一）水域保持自然、生态，与周围人文景观相协调，保护好滨水天际线；（二）水面保持清洁，及时清除塑料袋、油污、动物尸体、有害水生植物等漂浮废物，水体无发绿、发黑、发臭等污染现象；（三）岸坡保持整洁完好，无破损，无堆放垃圾，无定置渔网、渔箱。
清单义务适用
-/
def check_c7acdcf67786_26 : Rule := ⟨.duty, "城市水域应当符合下列要求：", ["水域保持自然、生态，与周围人文景观相协调，保护好滨水天际线", "水面保持清洁，及时清除塑料袋、油污、动物尸体、有害水生植物等漂浮废物，水体无发绿、发黑、发臭等污染现象", "岸坡保持整洁完好，无破损，无堆放垃圾，无定置渔网、渔箱"]⟩
theorem rule_c7acdcf67786_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_c7acdcf67786_26.items[k]? = some s) (a : eligible e s) :
    review check_c7acdcf67786_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c7acdcf67786_26 e k s h a
example : tests check_c7acdcf67786_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

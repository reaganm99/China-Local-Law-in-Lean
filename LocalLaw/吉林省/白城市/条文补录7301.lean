import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第三条（节选）　本条例所称乡村旅游，是指依托乡村自然和人文等资源开展的观光游览、休闲度假、亲子娱乐、运动康养、研学教育、商务会展等形式的旅游活动。
定义的属类与限定语核对
-/
def check_35e5170346a1_3 : Rule :=
  ⟨"乡村旅游", "依托乡村自然和人文等资源开展的观光游览、休闲度假、亲子娱乐、运动康养、研学教育、商务会展等形式", "旅游活动", []⟩
theorem rule_35e5170346a1_3 (e : Evidence) :
    review check_35e5170346a1_3 e = .matched ↔ fits check_35e5170346a1_3 e :=
  matched_iff check_35e5170346a1_3 e
example : tests check_35e5170346a1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第三条（节选）　本条例所称农贸市场，是指以食用农产品现货零售交易为主，为买卖双方提供经常性的、公开的、配套设施较齐全的、固定的交易服务场所。
定义的属类与限定语核对
-/
def check_52ca4ea54e95_3 : Rule :=
  ⟨"农贸市场", "以食用农产品现货零售交易为主，为买卖双方提供经常性的、公开的、配套设施较齐全的、固定", "交易服务场所", []⟩
theorem rule_52ca4ea54e95_3 (e : Evidence) :
    review check_52ca4ea54e95_3 e = .matched ↔ fits check_52ca4ea54e95_3 e :=
  matched_iff check_52ca4ea54e95_3 e
example : tests check_52ca4ea54e95_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第三条（节选）　本条例所称保护范围，是指对文物保护单位本体及周围一定范围实施重点保护的区域。
定义的属类与限定语核对
-/
def check_ad708deb756c_3 : Rule :=
  ⟨"保护范围", "对文物保护单位本体及周围一定范围实施重点保护", "区域", []⟩
theorem rule_ad708deb756c_3 (e : Evidence) :
    review check_ad708deb756c_3 e = .matched ↔ fits check_ad708deb756c_3 e :=
  matched_iff check_ad708deb756c_3 e
example : tests check_ad708deb756c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第三条（节选）　本条例所称城市管理，是指市、区人民政府、开发区（园区）管委会及有关部门，对城市市容环境卫生、市政公用设施、园林绿化及与城市管理相关的公共事务和秩序实施管理的活动。
定义的属类与限定语核对
-/
def check_3bc1c66bd82d_3 : Rule :=
  ⟨"城市管理", "市、区人民政府、开发区（园区）管委会及有关部门，对城市市容环境卫生、市政公用设施、园林绿化及与城市管理相关的公共事务和秩序实施管理", "活动", []⟩
theorem rule_3bc1c66bd82d_3 (e : Evidence) :
    review check_3bc1c66bd82d_3 e = .matched ↔ fits check_3bc1c66bd82d_3 e :=
  matched_iff check_3bc1c66bd82d_3 e
example : tests check_3bc1c66bd82d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第三十八条（节选）　本条例所称城市绿线是指城市各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_4759872cec30_38 : Rule :=
  ⟨"城市绿线", "城市各类绿地范围", "控制线", []⟩
theorem rule_4759872cec30_38 (e : Evidence) :
    review check_4759872cec30_38 e = .matched ↔ fits check_4759872cec30_38 e :=
  matched_iff check_4759872cec30_38 e
example : tests check_4759872cec30_38 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，践行社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_54c40e0d3ebe_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，践行社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_54c40e0d3ebe_3 (e : Evidence) :
    review check_54c40e0d3ebe_3 e = .matched ↔ fits check_54c40e0d3ebe_3 e :=
  matched_iff check_54c40e0d3ebe_3 e
example : tests check_54c40e0d3ebe_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

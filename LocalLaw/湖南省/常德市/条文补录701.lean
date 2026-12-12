import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《常德市住宅小区电动车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef3ca444afc
原文节选
第一条（节选）　村民委员会、居民委员会应当协助做好相关工作。
村居委员会职责
-/
def check_49e4f1c6e945_1 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好相关工作", false⟩
theorem rule_49e4f1c6e945_1 (xs : List Entry) :
    review check_49e4f1c6e945_1 xs = .conflict ↔ ∃ x ∈ xs, contrary check_49e4f1c6e945_1 x :=
  witness _ _
example : tests check_49e4f1c6e945_1 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第五条（节选）　居民委员会、村民委员会应当加强文明行为的宣传和引导，协助相关单位开展文明行为促进工作。
村居委员会职责
-/
def check_4abf8979d4ce_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "加强文明行为的宣传和引导，协助相关单位开展文明行为促进工作", false⟩
theorem rule_4abf8979d4ce_5 (xs : List Entry) :
    review check_4abf8979d4ce_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4abf8979d4ce_5 x :=
  witness _ _
example : tests check_4abf8979d4ce_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第六条（节选）　任何单位和个人应当积极参与，自觉抵制不文明行为。
普遍义务
-/
def check_4abf8979d4ce_6 : Rule := ⟨.publicActors, "任何单位和个人", "积极参与，自觉抵制不文明行为", false⟩
theorem rule_4abf8979d4ce_6 (xs : List Entry) :
    review check_4abf8979d4ce_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4abf8979d4ce_6 x :=
  witness _ _
example : tests check_4abf8979d4ce_6 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第八条（节选）　村民委员会、居民委员会应当组织公共区域卫生清扫，开展生活垃圾管理的宣传和指导，督促单位和个人开展生活垃圾分类投放等工作。
村居委员会职责
-/
def check_b9067eec8956_8 : Rule := ⟨.committees, "村民委员会、居民委员会", "组织公共区域卫生清扫，开展生活垃圾管理的宣传和指导，督促单位和个人开展生活垃圾分类投放等工作", false⟩
theorem rule_b9067eec8956_8 (xs : List Entry) :
    review check_b9067eec8956_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9067eec8956_8 x :=
  witness _ _
example : tests check_b9067eec8956_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第十条（节选）　县级以上人民政府应当按照产生者付费原则，逐步建立分类计价、按量收费的生活垃圾处理收费制度。
县级以上职责
-/
def check_b9067eec8956_10 : Rule := ⟨.countyUp, "县级以上人民政府", "按照产生者付费原则，逐步建立分类计价、按量收费的生活垃圾处理收费制度", false⟩
theorem rule_b9067eec8956_10 (xs : List Entry) :
    review check_b9067eec8956_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9067eec8956_10 x :=
  witness _ _
example : tests check_b9067eec8956_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《常德市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee
原文节选
第四条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处依法做好饮用水水源保护有关工作。
村居委员会职责
-/
def check_e5d9c831fa02_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处依法做好饮用水水源保护有关工作", false⟩
theorem rule_e5d9c831fa02_4 (xs : List Entry) :
    review check_e5d9c831fa02_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5d9c831fa02_4 x :=
  witness _ _
example : tests check_e5d9c831fa02_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

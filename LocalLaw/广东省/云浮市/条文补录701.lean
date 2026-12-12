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

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第五条（节选）　村民委员会、居民委员会应当协助人民政府开展市容和环境卫生工作，组织制定维护市容和环境卫生的村规民约、居民公约，动员村民、居民积极参与市容和环境卫生工作。
村居委员会职责
-/
def check_00aef399f7f7_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助人民政府开展市容和环境卫生工作，组织制定维护市容和环境卫生的村规民约、居民公约，动员村民、居民积极参与市容和环境卫生工作", false⟩
theorem rule_00aef399f7f7_5 (xs : List Entry) :
    review check_00aef399f7f7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00aef399f7f7_5 x :=
  witness _ _
example : tests check_00aef399f7f7_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第五条（节选）　村民委员会、居民委员会应当协助做好排水与污水处理工作。
村居委员会职责
-/
def check_a17d194bf51c_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好排水与污水处理工作", false⟩
theorem rule_a17d194bf51c_5 (xs : List Entry) :
    review check_a17d194bf51c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a17d194bf51c_5 x :=
  witness _ _
example : tests check_a17d194bf51c_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第七条（节选）　村民委员会、居民委员会应当加强对文明行为的宣传、教育和引导，推动将文明行为规范纳入村规民约、居民公约，协助做好文明行为促进工作。
村居委员会职责
-/
def check_d797307f3cdf_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强对文明行为的宣传、教育和引导，推动将文明行为规范纳入村规民约、居民公约，协助做好文明行为促进工作", false⟩
theorem rule_d797307f3cdf_7 (xs : List Entry) :
    review check_d797307f3cdf_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d797307f3cdf_7 x :=
  witness _ _
example : tests check_d797307f3cdf_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第十六条（节选）　村（居）民委员会应当配合做好监测设施、站点建设和维护相关工作。
村居委员会职责
-/
def check_a3bfdf7b4694_16 : Rule := ⟨.committees, "村（居）民委员会", "配合做好监测设施、站点建设和维护相关工作", false⟩
theorem rule_a3bfdf7b4694_16 (xs : List Entry) :
    review check_a3bfdf7b4694_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3bfdf7b4694_16 x :=
  witness _ _
example : tests check_a3bfdf7b4694_16 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第三十三条（节选）　村（居）民委员会应当根据镇人民政府、街道办事处的要求和实际情况，协助做好应急救援物资、生活必需品和应急处置装备的储备工作。
村居委员会职责
-/
def check_a3bfdf7b4694_33 : Rule := ⟨.committees, "村（居）民委员会", "根据镇人民政府、街道办事处的要求和实际情况，协助做好应急救援物资、生活必需品和应急处置装备的储备工作", false⟩
theorem rule_a3bfdf7b4694_33 (xs : List Entry) :
    review check_a3bfdf7b4694_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3bfdf7b4694_33 x :=
  witness _ _
example : tests check_a3bfdf7b4694_33 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第五条（节选）　村民委员会、居民委员会应当协助政府及其相关部门做好生活垃圾管理工作。
村居委员会职责
-/
def check_00da94801d25_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助政府及其相关部门做好生活垃圾管理工作", false⟩
theorem rule_00da94801d25_5 (xs : List Entry) :
    review check_00da94801d25_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00da94801d25_5 x :=
  witness _ _
example : tests check_00da94801d25_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第二十六条（节选）　村民委员会、居民委员会应当协助提供本区域内的畜禽养殖场所情况。
村居委员会职责
-/
def check_212ff0d5ddb7_26 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助提供本区域内的畜禽养殖场所情况", false⟩
theorem rule_212ff0d5ddb7_26 (xs : List Entry) :
    review check_212ff0d5ddb7_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_212ff0d5ddb7_26 x :=
  witness _ _
example : tests check_212ff0d5ddb7_26 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

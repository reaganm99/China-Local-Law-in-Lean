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

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第十三条（节选）　任何单位和个人不得擅自占用和破坏农田防护林灌溉设施。
普遍禁止
-/
def check_e13c6e9a5fe4_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用和破坏农田防护林灌溉设施", true⟩
theorem rule_e13c6e9a5fe4_13 (xs : List Entry) :
    review check_e13c6e9a5fe4_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e13c6e9a5fe4_13 x :=
  witness _ _
example : tests check_e13c6e9a5fe4_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府赋予的管理职责和行政执法职权，开展扬尘污染防治工作。
乡镇和街道职责
-/
def check_7b82deb6ddfb_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府赋予的管理职责和行政执法职权，开展扬尘污染防治工作", false⟩
theorem rule_7b82deb6ddfb_7 (xs : List Entry) :
    review check_7b82deb6ddfb_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b82deb6ddfb_7 x :=
  witness _ _
example : tests check_7b82deb6ddfb_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照各自职责做好文明行为的宣传、落实等工作。
乡镇和街道职责
-/
def check_59343dd7948c_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照各自职责做好文明行为的宣传、落实等工作", false⟩
theorem rule_59343dd7948c_5 (xs : List Entry) :
    review check_59343dd7948c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59343dd7948c_5 x :=
  witness _ _
example : tests check_59343dd7948c_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第五条（节选）　村民委员会、居民委员会应当协助做好相关工作。
村居委员会职责
-/
def check_dd769864939c_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好相关工作", false⟩
theorem rule_dd769864939c_5 (xs : List Entry) :
    review check_dd769864939c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd769864939c_5 x :=
  witness _ _
example : tests check_dd769864939c_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依法做好本行政区域内饮用水水源地保护的相关工作。
乡镇和街道职责
-/
def check_0d34ae0a35ec_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好本行政区域内饮用水水源地保护的相关工作", false⟩
theorem rule_0d34ae0a35ec_4 (xs : List Entry) :
    review check_0d34ae0a35ec_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d34ae0a35ec_4 x :=
  witness _ _
example : tests check_0d34ae0a35ec_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第五条（节选）　村（居）民委员会应当鼓励和引导村（居）民保护饮用水水源地，在村规民约或者居民公约中规定村（居）民保护饮用水水源地的义务。
村居委员会职责
-/
def check_0d34ae0a35ec_5 : Rule := ⟨.committees, "村（居）民委员会", "鼓励和引导村（居）民保护饮用水水源地，在村规民约或者居民公约中规定村（居）民保护饮用水水源地的义务", false⟩
theorem rule_0d34ae0a35ec_5 (xs : List Entry) :
    review check_0d34ae0a35ec_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d34ae0a35ec_5 x :=
  witness _ _
example : tests check_0d34ae0a35ec_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第十四条（节选）　任何单位和个人不得擅自移动、改变、盗窃、损毁地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_0d34ae0a35ec_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、改变、盗窃、损毁地理界标、警示标志和隔离防护设施", true⟩
theorem rule_0d34ae0a35ec_14 (xs : List Entry) :
    review check_0d34ae0a35ec_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d34ae0a35ec_14 x :=
  witness _ _
example : tests check_0d34ae0a35ec_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

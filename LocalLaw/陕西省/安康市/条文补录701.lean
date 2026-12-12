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

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第二十四条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_32044757cabb_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_32044757cabb_24 (xs : List Entry) :
    review check_32044757cabb_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32044757cabb_24 x :=
  witness _ _
example : tests check_32044757cabb_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第二十九条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、遗撒污泥。
普遍禁止
-/
def check_9aef9bf942a0_29 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、遗撒污泥", true⟩
theorem rule_9aef9bf942a0_29 (xs : List Entry) :
    review check_9aef9bf942a0_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9aef9bf942a0_29 x :=
  witness _ _
example : tests check_9aef9bf942a0_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第七条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织作用，依法设立老年人工作组织，协助镇人民政府、街道办事处和相关单位做好居家老年人基本信息登记、服务需求反映、养老服务设施管理等工作，开展探访关爱、互助养老、志愿服务等活动，为各类居家养老服务机构开展养老服务活动提供便利。
村居委员会职责
-/
def check_7b9186209e1a_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织作用，依法设立老年人工作组织，协助镇人民政府、街道办事处和相关单位做好居家老年人基本信息登记、服务需求反映、养老服务设施管理等工作，开展探访关爱、互助养老、志愿服务等活动，为各类居家养老服务机构开展养老服务活动提供便利", false⟩
theorem rule_7b9186209e1a_7 (xs : List Entry) :
    review check_7b9186209e1a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b9186209e1a_7 x :=
  witness _ _
example : tests check_7b9186209e1a_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第四条（节选）　村（居）民委员会应当协助镇人民政府、街道办事处开展应急准备、预警响应、避险转移和自救互救等有关工作。
村居委员会职责
-/
def check_4936727d4114_4 : Rule := ⟨.committees, "村（居）民委员会", "协助镇人民政府、街道办事处开展应急准备、预警响应、避险转移和自救互救等有关工作", false⟩
theorem rule_4936727d4114_4 (xs : List Entry) :
    review check_4936727d4114_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4936727d4114_4 x :=
  witness _ _
example : tests check_4936727d4114_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第十条（节选）　村（居）民委员会应当利用广播喇叭、鸣锣吹哨、防洪警报等多种方式，及时传播预警信息。
村居委员会职责
-/
def check_4936727d4114_10 : Rule := ⟨.committees, "村（居）民委员会", "利用广播喇叭、鸣锣吹哨、防洪警报等多种方式，及时传播预警信息", false⟩
theorem rule_4936727d4114_10 (xs : List Entry) :
    review check_4936727d4114_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4936727d4114_10 x :=
  witness _ _
example : tests check_4936727d4114_10 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第二十四条（节选）　任何单位和个人不得擅自移动、损毁界桩和标识牌。
普遍禁止
-/
def check_37668a2b39dc_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁界桩和标识牌", true⟩
theorem rule_37668a2b39dc_24 (xs : List Entry) :
    review check_37668a2b39dc_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37668a2b39dc_24 x :=
  witness _ _
example : tests check_37668a2b39dc_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第四条（节选）　村（居）民委员会应当协助所在地镇人民政府、街道办事处做好生态文明建设相关工作。
村居委员会职责
-/
def check_5d7e0c0b3893_4 : Rule := ⟨.committees, "村（居）民委员会", "协助所在地镇人民政府、街道办事处做好生态文明建设相关工作", false⟩
theorem rule_5d7e0c0b3893_4 (xs : List Entry) :
    review check_5d7e0c0b3893_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d7e0c0b3893_4 x :=
  witness _ _
example : tests check_5d7e0c0b3893_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第十三条（节选）　任何单位和个人都应当遵守国家和省依法划定的生态保护红线。
普遍义务
-/
def check_5d7e0c0b3893_13 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守国家和省依法划定的生态保护红线", false⟩
theorem rule_5d7e0c0b3893_13 (xs : List Entry) :
    review check_5d7e0c0b3893_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d7e0c0b3893_13 x :=
  witness _ _
example : tests check_5d7e0c0b3893_13 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第五条（节选）　村（居）民委员会应当协助做好生态旅游发展相关工作。
村居委员会职责
-/
def check_4bfbf97d6eb8_5 : Rule := ⟨.committees, "村（居）民委员会", "协助做好生态旅游发展相关工作", false⟩
theorem rule_4bfbf97d6eb8_5 (xs : List Entry) :
    review check_4bfbf97d6eb8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bfbf97d6eb8_5 x :=
  witness _ _
example : tests check_4bfbf97d6eb8_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第四条（节选）　村（居）民委员会应当协助人民政府做好硒资源保护、利用与管理工作。
村居委员会职责
-/
def check_cb192b0190a6_4 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府做好硒资源保护、利用与管理工作", false⟩
theorem rule_cb192b0190a6_4 (xs : List Entry) :
    review check_cb192b0190a6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb192b0190a6_4 x :=
  witness _ _
example : tests check_cb192b0190a6_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第八条（节选）　村（居）民委员会应当协助、配合人民政府和有关部门做好红色文化遗存保护利用相关工作。
村居委员会职责
-/
def check_279066df337a_8 : Rule := ⟨.committees, "村（居）民委员会", "协助、配合人民政府和有关部门做好红色文化遗存保护利用相关工作", false⟩
theorem rule_279066df337a_8 (xs : List Entry) :
    review check_279066df337a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_279066df337a_8 x :=
  witness _ _
example : tests check_279066df337a_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

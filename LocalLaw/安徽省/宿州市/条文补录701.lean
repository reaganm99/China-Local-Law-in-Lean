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

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第六条（节选）　各级人民政府、有关部门、开发区管理机构应当根据本地经济发展水平、产业布局需求、市场主体关切等实际，在法定职责权限内围绕产业促进、要素保障等方面，科学合理制定有利于市场主体生存发展壮大、有利于经济持续健康发展、有利于改善就业等优惠政策。
各级职责
-/
def check_6504949c0f4e_6 : Rule := ⟨.localLevels, "各级人民政府、有关部门、开发区管理机构", "根据本地经济发展水平、产业布局需求、市场主体关切等实际，在法定职责权限内围绕产业促进、要素保障等方面，科学合理制定有利于市场主体生存发展壮大、有利于经济持续健康发展、有利于改善就业等优惠政策", false⟩
theorem rule_6504949c0f4e_6 (xs : List Entry) :
    review check_6504949c0f4e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6504949c0f4e_6 x :=
  witness _ _
example : tests check_6504949c0f4e_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第七条（节选）　各级人民政府、有关部门、开发区管理机构应当利用政府信息公开等平台，集中公布本单位现行有效的优惠政策、兑现责任单位及兑现事项办理指南。
各级职责
-/
def check_6504949c0f4e_7 : Rule := ⟨.localLevels, "各级人民政府、有关部门、开发区管理机构", "利用政府信息公开等平台，集中公布本单位现行有效的优惠政策、兑现责任单位及兑现事项办理指南", false⟩
theorem rule_6504949c0f4e_7 (xs : List Entry) :
    review check_6504949c0f4e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6504949c0f4e_7 x :=
  witness _ _
example : tests check_6504949c0f4e_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第二十条（节选）　各级人民政府、有关部门、开发区管理机构应当按照构建亲清新型政商关系的要求，建立畅通有效的政企沟通机制，通过举办企业家接待日、企业家沙龙等活动及时听取市场主体的反映和诉求，了解市场主体生产经营中遇到的困难和问题，并依法帮助其解决。
各级职责
-/
def check_6504949c0f4e_20 : Rule := ⟨.localLevels, "各级人民政府、有关部门、开发区管理机构", "按照构建亲清新型政商关系的要求，建立畅通有效的政企沟通机制，通过举办企业家接待日、企业家沙龙等活动及时听取市场主体的反映和诉求，了解市场主体生产经营中遇到的困难和问题，并依法帮助其解决", false⟩
theorem rule_6504949c0f4e_20 (xs : List Entry) :
    review check_6504949c0f4e_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6504949c0f4e_20 x :=
  witness _ _
example : tests check_6504949c0f4e_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第十七条（节选）　乡（镇）人民政府、街道办事处应当根据农村垃圾治理专项规划制定农村垃圾治理方案，明确本辖区内垃圾收集点的布局，保证每个自然村、居民小区都有适量的垃圾收集点。
乡镇和街道职责
-/
def check_224267fe70b0_17 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据农村垃圾治理专项规划制定农村垃圾治理方案，明确本辖区内垃圾收集点的布局，保证每个自然村、居民小区都有适量的垃圾收集点", false⟩
theorem rule_224267fe70b0_17 (xs : List Entry) :
    review check_224267fe70b0_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_224267fe70b0_17 x :=
  witness _ _
example : tests check_224267fe70b0_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第八条（节选）　任何组织和个人不得违反有关环境保护法律、法规的规定向夹沟香稻米种植区域排放或者倾倒废水、废气、固体废物或者其他有毒有害物质。
普遍禁止
-/
def check_5457261f9b26_8 : Rule := ⟨.publicActors, "任何组织和个人", "违反有关环境保护法律、法规的规定向夹沟香稻米种植区域排放或者倾倒废水、废气、固体废物或者其他有毒有害物质", true⟩
theorem rule_5457261f9b26_8 (xs : List Entry) :
    review check_5457261f9b26_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5457261f9b26_8 x :=
  witness _ _
example : tests check_5457261f9b26_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二十四条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_14f988fc7124_24 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_14f988fc7124_24 (xs : List Entry) :
    review check_14f988fc7124_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14f988fc7124_24 x :=
  witness _ _
example : tests check_14f988fc7124_24 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照各自职责，并根据上级人民政府及有关部门的要求做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_144c768c5c3d_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照各自职责，并根据上级人民政府及有关部门的要求做好本辖区内的文明行为促进工作", false⟩
theorem rule_144c768c5c3d_6 (xs : List Entry) :
    review check_144c768c5c3d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_144c768c5c3d_6 x :=
  witness _ _
example : tests check_144c768c5c3d_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第十一条（节选）　任何单位和个人不得擅自设置、移动、涂污、篡改、损毁纪念标识或者保护标识。
普遍禁止
-/
def check_194f2de6a466_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂污、篡改、损毁纪念标识或者保护标识", true⟩
theorem rule_194f2de6a466_11 (xs : List Entry) :
    review check_194f2de6a466_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_194f2de6a466_11 x :=
  witness _ _
example : tests check_194f2de6a466_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

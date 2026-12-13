import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当在衢州有礼周，组织开展集中宣传、主题论坛、志愿服务等活动，并可以组织开展具有地方、行业特色的文明行为促进活动。
义务和选项分句分别核对
-/
def check_96feec3a0e45_7 : Rule :=
  ⟨⟨"市、县（市、区）人民政府及其有关部门", .duty, "在衢州有礼周，组织开展集中宣传、主题论坛、志愿服务等活动"⟩, ⟨"并", .option, "组织开展具有地方、行业特色的文明行为促进活动"⟩⟩
theorem rule_96feec3a0e45_7 (a b : Evidence) :
    verified check_96feec3a0e45_7.first a (review check_96feec3a0e45_7 a b).1 ∧
    verified check_96feec3a0e45_7.second b (review check_96feec3a0e45_7 a b).2 :=
  verified_pair check_96feec3a0e45_7 a b
example : tests check_96feec3a0e45_7 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第十六条（节选）　经本条例第十三条第三款规定的单位依法授权，市发展改革、交通运输、住房和城乡建设、农业农村、林业等相关领域碳账户建设部门可以向有关国家机关、事业单位、公共服务运营单位和企业归集数据，数源单位应当予以配合。
选项和义务分句分别核对
-/
def check_4d16a80d1738_16 : Rule :=
  ⟨⟨"经本条例第十三条第三款规定的单位依法授权，市发展改革、交通运输、住房和城乡建设、农业农村、林业等相关领域碳账户建设部门", .option, "向有关国家机关、事业单位、公共服务运营单位和企业归集数据"⟩, ⟨"数源单位", .duty, "予以配合"⟩⟩
theorem rule_4d16a80d1738_16 (a b : Evidence) :
    verified check_4d16a80d1738_16.first a (review check_4d16a80d1738_16 a b).1 ∧
    verified check_4d16a80d1738_16.second b (review check_4d16a80d1738_16 a b).2 :=
  verified_pair check_4d16a80d1738_16 a b
example : tests check_4d16a80d1738_16 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第二十七条（节选）　经居民个人依法授权，个人碳账户系统建设部门可以向本市行政区域内的供电、供气、供水、公共交通等公共服务运营单位，以及金融机构、互联网平台、再生资源回收等单位调取个人绿色低碳行为数据，相关单位应当依法予以配合。
选项和义务分句分别核对
-/
def check_4d16a80d1738_27 : Rule :=
  ⟨⟨"经居民个人依法授权，个人碳账户系统建设部门", .option, "向本市行政区域内的供电、供气、供水、公共交通等公共服务运营单位，以及金融机构、互联网平台、再生资源回收等单位调取个人绿色低碳行为数据"⟩, ⟨"相关单位", .duty, "依法予以配合"⟩⟩
theorem rule_4d16a80d1738_27 (a b : Evidence) :
    verified check_4d16a80d1738_27.first a (review check_4d16a80d1738_27 a b).1 ∧
    verified check_4d16a80d1738_27.second b (review check_4d16a80d1738_27 a b).2 :=
  verified_pair check_4d16a80d1738_27 a b
example : tests check_4d16a80d1738_27 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement

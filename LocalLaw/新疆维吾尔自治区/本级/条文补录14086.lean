import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三十条（节选）　对拒不整改或者不停止施工的，应当及时向交通运输主管部门及其他相关部门报告。
条件与行为同案核对
-/
def check_296239ff5565_30 : Rule :=
  ⟨"对拒不整改或者不停止施工", .condition, .duty, "及时向交通运输主管部门及其他相关部门报告"⟩
theorem rule_296239ff5565_30 (e : Evidence) :
    review check_296239ff5565_30 e = present check_296239ff5565_30.mode ↔ matched check_296239ff5565_30 e :=
  present_iff check_296239ff5565_30 e
example : tests check_296239ff5565_30 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二十七条（节选）　竣工验收时，应当有自然资源主管部门参加；
参照事件与行动次序核对
-/
def check_0f91cdb3f4e2_27 : Rule :=
  ⟨"竣工验收", .during, .duty, "有自然资源主管部门参加"⟩
theorem rule_0f91cdb3f4e2_27 (e : Evidence) :
    review check_0f91cdb3f4e2_27 e = present check_0f91cdb3f4e2_27.mode ↔ matched check_0f91cdb3f4e2_27 e :=
  present_iff check_0f91cdb3f4e2_27 e
example : tests check_0f91cdb3f4e2_27 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第十六条（节选）　破坏地表植被的，应当及时恢复；
条件与行为同案核对
-/
def check_5338eb723ebe_16 : Rule :=
  ⟨"破坏地表植被", .condition, .duty, "及时恢复"⟩
theorem rule_5338eb723ebe_16 (e : Evidence) :
    review check_5338eb723ebe_16 e = present check_5338eb723ebe_16.mode ↔ matched check_5338eb723ebe_16 e :=
  present_iff check_5338eb723ebe_16 e
example : tests check_5338eb723ebe_16 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第十九条（节选）　已有的建筑物对坎儿井造成损害的，应当采取补救措施。
条件与行为同案核对
-/
def check_b4af8d981ad3_19 : Rule :=
  ⟨"已有的建筑物对坎儿井造成损害", .condition, .duty, "采取补救措施"⟩
theorem rule_b4af8d981ad3_19 (e : Evidence) :
    review check_b4af8d981ad3_19 e = present check_b4af8d981ad3_19.mode ↔ matched check_b4af8d981ad3_19 e :=
  present_iff check_b4af8d981ad3_19 e
example : tests check_b4af8d981ad3_19 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二十六条（节选）　利用坎儿井从事经营、旅游、展示等活动的，应当符合坎儿井保护和利用方案，
条件与行为同案核对
-/
def check_b4af8d981ad3_26 : Rule :=
  ⟨"利用坎儿井从事经营、旅游、展示等活动", .condition, .duty, "符合坎儿井保护和利用方案"⟩
theorem rule_b4af8d981ad3_26 (e : Evidence) :
    review check_b4af8d981ad3_26 e = present check_b4af8d981ad3_26.mode ↔ matched check_b4af8d981ad3_26 e :=
  present_iff check_b4af8d981ad3_26 e
example : tests check_b4af8d981ad3_26 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第十六条（节选）　改建、扩建生鲜乳收购站的，应当依法向原发证机关申请换发生鲜乳收购许可证。
条件与行为同案核对
-/
def check_501be4bbe817_16 : Rule :=
  ⟨"改建、扩建生鲜乳收购站", .condition, .duty, "依法向原发证机关申请换发生鲜乳收购许可证"⟩
theorem rule_501be4bbe817_16 (e : Evidence) :
    review check_501be4bbe817_16 e = present check_501be4bbe817_16.mode ↔ matched check_501be4bbe817_16 e :=
  present_iff check_501be4bbe817_16 e
example : tests check_501be4bbe817_16 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第五十三条（节选）　已经设立的，应当依法修改城市、镇总体规划，
条件与行为同案核对
-/
def check_751548831eca_53 : Rule :=
  ⟨"已经设立", .condition, .duty, "依法修改城市、镇总体规划"⟩
theorem rule_751548831eca_53 (e : Evidence) :
    review check_751548831eca_53 e = present check_751548831eca_53.mode ↔ matched check_751548831eca_53 e :=
  present_iff check_751548831eca_53 e
example : tests check_751548831eca_53 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三十条（节选）　建设单位在工程开工前，应当依法办理施工图设计文件审查、工程质量安全监督等手续，
参照事件与行动次序核对
-/
def check_3ed6fe051900_30 : Rule :=
  ⟨"建设单位在工程开工", .before, .duty, "依法办理施工图设计文件审查、工程质量安全监督等手续"⟩
theorem rule_3ed6fe051900_30 (e : Evidence) :
    review check_3ed6fe051900_30 e = present check_3ed6fe051900_30.mode ↔ matched check_3ed6fe051900_30 e :=
  present_iff check_3ed6fe051900_30 e
example : tests check_3ed6fe051900_30 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .fulfilled, .wrongOccasion, .wrongOccasion] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第十四条（节选）　在执行协议过程中发生争议的，应当报请上一级河道主管机关处理，
条件与行为同案核对
-/
def check_4345d7e6c99b_14 : Rule :=
  ⟨"在执行协议过程中发生争议", .condition, .duty, "报请上一级河道主管机关处理"⟩
theorem rule_4345d7e6c99b_14 (e : Evidence) :
    review check_4345d7e6c99b_14 e = present check_4345d7e6c99b_14.mode ↔ matched check_4345d7e6c99b_14 e :=
  present_iff check_4345d7e6c99b_14 e
example : tests check_4345d7e6c99b_14 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第四十一条（节选）　信用主体提出不公开其表彰、志愿服务、慈善捐赠、见义勇为等守信信息的，应当尊重其意愿，
条件与行为同案核对
-/
def check_e1a22fb29741_41 : Rule :=
  ⟨"信用主体提出不公开其表彰、志愿服务、慈善捐赠、见义勇为等守信信息", .condition, .duty, "尊重其意愿"⟩
theorem rule_e1a22fb29741_41 (e : Evidence) :
    review check_e1a22fb29741_41 e = present check_e1a22fb29741_41.mode ↔ matched check_e1a22fb29741_41 e :=
  present_iff check_e1a22fb29741_41 e
example : tests check_e1a22fb29741_41 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第三十八条（节选）　依法属于人民法院受理范围的，可以向人民法院提起诉讼。
条件与行为同案核对
-/
def check_f5bd4de48afe_38 : Rule :=
  ⟨"依法属于人民法院受理范围", .condition, .option, "向人民法院提起诉讼"⟩
theorem rule_f5bd4de48afe_38 (e : Evidence) :
    review check_f5bd4de48afe_38 e = present check_f5bd4de48afe_38.mode ↔ matched check_f5bd4de48afe_38 e :=
  present_iff check_f5bd4de48afe_38 e
example : tests check_f5bd4de48afe_38 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四十五条（节选）　双方协商或者调解不成的，可以向劳动争议仲裁机构申请仲裁；
条件与行为同案核对
-/
def check_505ecf508649_45 : Rule :=
  ⟨"双方协商或者调解不成", .condition, .option, "向劳动争议仲裁机构申请仲裁"⟩
theorem rule_505ecf508649_45 (e : Evidence) :
    review check_505ecf508649_45 e = present check_505ecf508649_45.mode ↔ matched check_505ecf508649_45 e :=
  present_iff check_505ecf508649_45 e
example : tests check_505ecf508649_45 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

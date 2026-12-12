import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第八条（节选）　市、县（区）人民政府应当每年向本级人大常委会报告凤凰山区域生态环境保护工作情况，
逐年办理
-/
def check_fcdadaa00a97_8 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向本级人大常委会报告凤凰山区域生态环境保护工作情况"⟩
theorem rule_fcdadaa00a97_8 (e : Evidence) :
    review check_fcdadaa00a97_8 e = .complete ↔ fulfilled check_fcdadaa00a97_8 e :=
  complete_iff check_fcdadaa00a97_8 e
example : tests check_fcdadaa00a97_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第二十四条（节选）　经核实具有历史文化保护价值的潜在对象，县（区）住房城乡建设主管部门会同文物主管部门应当及时报送本级或者上一级人民政府确定为预先保护对象，
及时办理
-/
def check_c36883064121_24 : Rule := ⟨.time, "经核实具有历史文化保护价值的潜在对象，县（区）住房城乡建设主管部门会同文物主管部门", "及时", "报送本级或者上一级人民政府确定为预先保护对象"⟩
theorem rule_c36883064121_24 (e : Evidence) :
    review check_c36883064121_24 e = .complete ↔ fulfilled check_c36883064121_24 e :=
  complete_iff check_c36883064121_24 e
example : tests check_c36883064121_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第十四条（节选）　农业农村主管部门应当无偿向养护责任主体提供古茶树生产、加工的技术支持，
无偿办理
-/
def check_c1244ccf90f3_14 : Rule := ⟨.free, "农业农村主管部门", "无偿", "向养护责任主体提供古茶树生产、加工的技术支持"⟩
theorem rule_c1244ccf90f3_14 (e : Evidence) :
    review check_c1244ccf90f3_14 e = .complete ↔ fulfilled check_c1244ccf90f3_14 e :=
  complete_iff check_c1244ccf90f3_14 e
example : tests check_c1244ccf90f3_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第十四条（节选）　市、县（区）市容和环境卫生行政主管部门应当会同有关部门制定垃圾清扫、收集、运输和处置应急预案，
会同办理
-/
def check_33d3ab6c70fc_14 : Rule := ⟨.joint, "市、县（区）市容和环境卫生行政主管部门", "会同有关部门", "制定垃圾清扫、收集、运输和处置应急预案"⟩
theorem rule_33d3ab6c70fc_14 (e : Evidence) :
    review check_33d3ab6c70fc_14 e = .complete ↔ fulfilled check_33d3ab6c70fc_14 e :=
  complete_iff check_33d3ab6c70fc_14 e
example : tests check_33d3ab6c70fc_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第十八条（节选）　施工作业完毕后，应当及时清理现场，
及时办理
-/
def check_33d3ab6c70fc_18 : Rule := ⟨.time, "施工作业完毕后，", "及时", "清理现场"⟩
theorem rule_33d3ab6c70fc_18 (e : Evidence) :
    review check_33d3ab6c70fc_18 e = .complete ↔ fulfilled check_33d3ab6c70fc_18 e :=
  complete_iff check_33d3ab6c70fc_18 e
example : tests check_33d3ab6c70fc_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第二十二条（节选）　对违规停放车辆及时整理规范，对故障、破损车辆应当及时清理处置。
及时办理
-/
def check_33d3ab6c70fc_22 : Rule := ⟨.time, "对违规停放车辆及时整理规范，对故障、破损车辆", "及时", "清理处置"⟩
theorem rule_33d3ab6c70fc_22 (e : Evidence) :
    review check_33d3ab6c70fc_22 e = .complete ↔ fulfilled check_33d3ab6c70fc_22 e :=
  complete_iff check_33d3ab6c70fc_22 e
example : tests check_33d3ab6c70fc_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第四十八条（节选）　公共厕所应当免费对外开放。
免费办理
-/
def check_33d3ab6c70fc_48 : Rule := ⟨.free, "公共厕所", "免费", "对外开放"⟩
theorem rule_33d3ab6c70fc_48 (e : Evidence) :
    review check_33d3ab6c70fc_48 e = .complete ↔ fulfilled check_33d3ab6c70fc_48 e :=
  complete_iff check_33d3ab6c70fc_48 e
example : tests check_33d3ab6c70fc_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第二十四条（节选）　市、县（区）文化和旅游主管部门应当会同人力资源、商务、农业农村等主管部门制定和完善本地特色餐饮食品推荐目录，
会同办理
-/
def check_2b4f352f131a_24 : Rule := ⟨.joint, "市、县（区）文化和旅游主管部门", "会同人力资源、商务、农业农村等主管部门", "制定和完善本地特色餐饮食品推荐目录"⟩
theorem rule_2b4f352f131a_24 (e : Evidence) :
    review check_2b4f352f131a_24 e = .complete ↔ fulfilled check_2b4f352f131a_24 e :=
  complete_iff check_2b4f352f131a_24 e
example : tests check_2b4f352f131a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第二十五条（节选）　市、县（区）文化和旅游主管部门应当会同本级工业和信息化主管部门加强对工艺美术文化旅游的组织指导和宣传推广，
会同办理
-/
def check_2b4f352f131a_25 : Rule := ⟨.joint, "市、县（区）文化和旅游主管部门", "会同本级工业和信息化主管部门", "加强对工艺美术文化旅游的组织指导和宣传推广"⟩
theorem rule_2b4f352f131a_25 (e : Evidence) :
    review check_2b4f352f131a_25 e = .complete ↔ fulfilled check_2b4f352f131a_25 e :=
  complete_iff check_2b4f352f131a_25 e
example : tests check_2b4f352f131a_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三十九条（节选）　女职工集中的用人单位应当根据有关规定配备独立的母婴室。
依指定依据办理
-/
def check_16a035487d98_39 : Rule := ⟨.basis, "女职工集中的用人单位", "根据有关规定", "配备独立的母婴室"⟩
theorem rule_16a035487d98_39 (e : Evidence) :
    review check_16a035487d98_39 e = .complete ↔ fulfilled check_16a035487d98_39 e :=
  complete_iff check_16a035487d98_39 e
example : tests check_16a035487d98_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第七条（节选）　市、县（区）人民政府应当定期向同级人民代表大会常务委员会报告潮剧保护传承工作情况。
周期办理
-/
def check_6261a15caed8_7 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向同级人民代表大会常务委员会报告潮剧保护传承工作情况"⟩
theorem rule_6261a15caed8_7 (e : Evidence) :
    review check_6261a15caed8_7 e = .complete ↔ fulfilled check_6261a15caed8_7 e :=
  complete_iff check_6261a15caed8_7 e
example : tests check_6261a15caed8_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第十一条（节选）　住宅区因供电能力不足需要增加或者变更公用供电设施用地的，在新增用电需求方提供用地并征求供电企业意见后，供电企业应当按照国家和省有关规定报城乡规划等部门批准。
依指定依据办理
-/
def check_741c424fed92_11 : Rule := ⟨.basis, "住宅区因供电能力不足需要增加或者变更公用供电设施用地的，在新增用电需求方提供用地并征求供电企业意见后，供电企业", "按照国家和省有关规定", "报城乡规划等部门批准"⟩
theorem rule_741c424fed92_11 (e : Evidence) :
    review check_741c424fed92_11 e = .complete ↔ fulfilled check_741c424fed92_11 e :=
  complete_iff check_741c424fed92_11 e
example : tests check_741c424fed92_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第二十条（节选）　新建住宅区、大型公共建筑物、社会公共停车场应当按照国家有关规定建设充电设施，
依指定依据办理
-/
def check_741c424fed92_20 : Rule := ⟨.basis, "新建住宅区、大型公共建筑物、社会公共停车场", "按照国家有关规定", "建设充电设施"⟩
theorem rule_741c424fed92_20 (e : Evidence) :
    review check_741c424fed92_20 e = .complete ↔ fulfilled check_741c424fed92_20 e :=
  complete_iff check_741c424fed92_20 e
example : tests check_741c424fed92_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第二十五条（节选）　市、县（区）文化主管部门应当会同民族事务主管部门对列入畲族文化保护名录的项目保护情况进行监督。
会同办理
-/
def check_87f4c2b0d161_25 : Rule := ⟨.joint, "市、县（区）文化主管部门", "会同民族事务主管部门", "对列入畲族文化保护名录的项目保护情况进行监督"⟩
theorem rule_87f4c2b0d161_25 (e : Evidence) :
    review check_87f4c2b0d161_25 e = .complete ↔ fulfilled check_87f4c2b0d161_25 e :=
  complete_iff check_87f4c2b0d161_25 e
example : tests check_87f4c2b0d161_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第二十七条（节选）　不可移动红色文化资源的修缮维护，应当依照有关法律法规的规定办理相关手续。
依指定依据办理
-/
def check_c27a8ab3f674_27 : Rule := ⟨.basis, "不可移动红色文化资源的修缮维护，", "依照有关法律法规的规定", "办理相关手续"⟩
theorem rule_c27a8ab3f674_27 (e : Evidence) :
    review check_c27a8ab3f674_27 e = .complete ↔ fulfilled check_c27a8ab3f674_27 e :=
  complete_iff check_c27a8ab3f674_27 e
example : tests check_c27a8ab3f674_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第二十九条（节选）　市、县（区）人民政府文化、住房和城乡建设、退役军人工作主管部门和党史工作部门应当及时收集保存红色文化资源相关事件亲历者、幸存者、见证者的采访和口述资料，
及时办理
-/
def check_c27a8ab3f674_29 : Rule := ⟨.time, "市、县（区）人民政府文化、住房和城乡建设、退役军人工作主管部门和党史工作部门", "及时", "收集保存红色文化资源相关事件亲历者、幸存者、见证者的采访和口述资料"⟩
theorem rule_c27a8ab3f674_29 (e : Evidence) :
    review check_c27a8ab3f674_29 e = .complete ↔ fulfilled check_c27a8ab3f674_29 e :=
  complete_iff check_c27a8ab3f674_29 e
example : tests check_c27a8ab3f674_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第三十一条（节选）　具备开放条件的红色文化资源应当免费向公众开放，
免费办理
-/
def check_c27a8ab3f674_31 : Rule := ⟨.free, "具备开放条件的红色文化资源", "免费", "向公众开放"⟩
theorem rule_c27a8ab3f674_31 (e : Evidence) :
    review check_c27a8ab3f674_31 e = .complete ↔ fulfilled check_c27a8ab3f674_31 e :=
  complete_iff check_c27a8ab3f674_31 e
example : tests check_c27a8ab3f674_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第十二条（节选）　市、县（区）人民政府应当每年向同级人民代表大会常务委员会报告韩江流域水环境保护情况。
逐年办理
-/
def check_2c098f55f5e7_12 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向同级人民代表大会常务委员会报告韩江流域水环境保护情况"⟩
theorem rule_2c098f55f5e7_12 (e : Evidence) :
    review check_2c098f55f5e7_12 e = .complete ↔ fulfilled check_2c098f55f5e7_12 e :=
  complete_iff check_2c098f55f5e7_12 e
example : tests check_2c098f55f5e7_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

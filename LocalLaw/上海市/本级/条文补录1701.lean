import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第二十三条（节选）　本市建设、公安、交通等部门应当加强对口岸及其周边的道路、堆场等设施的建设管理，
加强工作
-/
def check_762eb46939fe_23 : Rule := ⟨"本市建设、公安、交通等部门", .strengthen, "对口岸及其周边的道路、堆场等设施的建设管理"⟩
theorem rule_762eb46939fe_23 (e : Evidence) :
    review check_762eb46939fe_23 e = .missing ↔ gap check_762eb46939fe_23 e :=
  gap_iff check_762eb46939fe_23 e
example : tests check_762eb46939fe_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第二十九条（节选）　相关区和乡镇人民政府应当开展村庄设计，
开展活动
-/
def check_94f4eb59eabd_29 : Rule := ⟨"相关区和乡镇人民政府", .conduct, "村庄设计"⟩
theorem rule_94f4eb59eabd_29 (e : Evidence) :
    review check_94f4eb59eabd_29 e = .missing ↔ gap check_94f4eb59eabd_29 e :=
  gap_iff check_94f4eb59eabd_29 e
example : tests check_94f4eb59eabd_29 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第三条（节选）　市人民代表大会常务委员会应当加强对代表建议、批评和意见办理工作的督促、检查。
加强工作
-/
def check_51bcb0cf8e0a_3 : Rule := ⟨"市人民代表大会常务委员会", .strengthen, "对代表建议、批评和意见办理工作的督促、检查"⟩
theorem rule_51bcb0cf8e0a_3 (e : Evidence) :
    review check_51bcb0cf8e0a_3 e = .missing ↔ gap check_51bcb0cf8e0a_3 e :=
  gap_iff check_51bcb0cf8e0a_3 e
example : tests check_51bcb0cf8e0a_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第四十五条（节选）　市口岸、交通、发展改革、市场监管等部门应当加强口岸收费管理。
加强工作
-/
def check_9f983cac7d49_45 : Rule := ⟨"市口岸、交通、发展改革、市场监管等部门", .strengthen, "口岸收费管理"⟩
theorem rule_9f983cac7d49_45 (e : Evidence) :
    review check_9f983cac7d49_45 e = .missing ↔ gap check_9f983cac7d49_45 e :=
  gap_iff check_9f983cac7d49_45 e
example : tests check_9f983cac7d49_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第十二条（节选）　商务、文化旅游等部门和会展行业组织应当加强国际交流合作，
加强工作
-/
def check_56181f5cf451_12 : Rule := ⟨"商务、文化旅游等部门和会展行业组织", .strengthen, "国际交流合作"⟩
theorem rule_56181f5cf451_12 (e : Evidence) :
    review check_56181f5cf451_12 e = .missing ↔ gap check_56181f5cf451_12 e :=
  gap_iff check_56181f5cf451_12 e
example : tests check_56181f5cf451_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第四十六条（节选）　市、区人民政府应当加强统筹协调，
加强工作
-/
def check_56181f5cf451_46 : Rule := ⟨"市、区人民政府", .strengthen, "统筹协调"⟩
theorem rule_56181f5cf451_46 (e : Evidence) :
    review check_56181f5cf451_46 e = .missing ↔ gap check_56181f5cf451_46 e :=
  gap_iff check_56181f5cf451_46 e
example : tests check_56181f5cf451_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第三十七条（节选）　商会、行业协会等社会组织应当加强行业自律管理，
加强工作
-/
def check_475433db1909_37 : Rule := ⟨"商会、行业协会等社会组织", .strengthen, "行业自律管理"⟩
theorem rule_475433db1909_37 (e : Evidence) :
    review check_475433db1909_37 e = .missing ↔ gap check_475433db1909_37 e :=
  gap_iff check_475433db1909_37 e
example : tests check_475433db1909_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第六条（节选）　市、区人民政府应当加强对科技成果转化工作的管理、指导和协调，
加强工作
-/
def check_b064a02fb8d5_6 : Rule := ⟨"市、区人民政府", .strengthen, "对科技成果转化工作的管理、指导和协调"⟩
theorem rule_b064a02fb8d5_6 (e : Evidence) :
    review check_b064a02fb8d5_6 e = .missing ↔ gap check_b064a02fb8d5_6 e :=
  gap_iff check_b064a02fb8d5_6 e
example : tests check_b064a02fb8d5_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第二十三条（节选）　邮轮公司、港口经营人和相关企业应当加强运营安全管理，
加强工作
-/
def check_233745c2c5d5_23 : Rule := ⟨"邮轮公司、港口经营人和相关企业", .strengthen, "运营安全管理"⟩
theorem rule_233745c2c5d5_23 (e : Evidence) :
    review check_233745c2c5d5_23 e = .missing ↔ gap check_233745c2c5d5_23 e :=
  gap_iff check_233745c2c5d5_23 e
example : tests check_233745c2c5d5_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第三十二条（节选）　各级人民代表大会常务委员会信访工作机构应当加强信访事项的督办，
加强工作
-/
def check_aed97cad5d74_32 : Rule := ⟨"各级人民代表大会常务委员会信访工作机构", .strengthen, "信访事项的督办"⟩
theorem rule_aed97cad5d74_32 (e : Evidence) :
    review check_aed97cad5d74_32 e = .missing ↔ gap check_aed97cad5d74_32 e :=
  gap_iff check_aed97cad5d74_32 e
example : tests check_aed97cad5d74_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第六十四条（节选）　公安机关应当加强医警联动，
加强工作
-/
def check_ebc060a6c84f_64 : Rule := ⟨"公安机关", .strengthen, "医警联动"⟩
theorem rule_ebc060a6c84f_64 (e : Evidence) :
    review check_ebc060a6c84f_64 e = .missing ↔ gap check_ebc060a6c84f_64 e :=
  gap_iff check_ebc060a6c84f_64 e
example : tests check_ebc060a6c84f_64 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第七十四条（节选）　市、区人民政府有关部门应当加强对与公共卫生事件预防、处置有关的慈善捐赠活动的规范管理，
加强工作
-/
def check_ebc060a6c84f_74 : Rule := ⟨"市、区人民政府有关部门", .strengthen, "对与公共卫生事件预防、处置有关的慈善捐赠活动的规范管理"⟩
theorem rule_ebc060a6c84f_74 (e : Evidence) :
    review check_ebc060a6c84f_74 e = .missing ↔ gap check_ebc060a6c84f_74 e :=
  gap_iff check_ebc060a6c84f_74 e
example : tests check_ebc060a6c84f_74 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第二十七条（节选）　各级人民政府应当组织提供流动图书馆、流动展览、流动演出、公益性电影放映等流动文化服务；
组织活动
-/
def check_59b5edb871ff_27 : Rule := ⟨"各级人民政府", .organize, "提供流动图书馆、流动展览、流动演出、公益性电影放映等流动文化服务"⟩
theorem rule_59b5edb871ff_27 (e : Evidence) :
    review check_59b5edb871ff_27 e = .missing ↔ gap check_59b5edb871ff_27 e :=
  gap_iff check_59b5edb871ff_27 e
example : tests check_59b5edb871ff_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第四十三条（节选）　各级人民政府应当加强高品质公共文化空间建设，
加强工作
-/
def check_59b5edb871ff_43 : Rule := ⟨"各级人民政府", .strengthen, "高品质公共文化空间建设"⟩
theorem rule_59b5edb871ff_43 (e : Evidence) :
    review check_59b5edb871ff_43 e = .missing ↔ gap check_59b5edb871ff_43 e :=
  gap_iff check_59b5edb871ff_43 e
example : tests check_59b5edb871ff_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第四十二条（节选）　市交通行政管理部门和市运输管理处、市交通执法总队、区交通行政管理部门、区运输管理机构、区交通执法机构应当加强对公共汽车和电车营运活动的监督检查。
加强工作
-/
def check_af824487afce_42 : Rule := ⟨"市交通行政管理部门和市运输管理处、市交通执法总队、区交通行政管理部门、区运输管理机构、区交通执法机构", .strengthen, "对公共汽车和电车营运活动的监督检查"⟩
theorem rule_af824487afce_42 (e : Evidence) :
    review check_af824487afce_42 e = .missing ↔ gap check_af824487afce_42 e :=
  gap_iff check_af824487afce_42 e
example : tests check_af824487afce_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第五条（节选）　市、区人民政府应当加强对辅警管理工作的组织领导，
加强工作
-/
def check_69c4d6e20a33_5 : Rule := ⟨"市、区人民政府", .strengthen, "对辅警管理工作的组织领导"⟩
theorem rule_69c4d6e20a33_5 (e : Evidence) :
    review check_69c4d6e20a33_5 e = .missing ↔ gap check_69c4d6e20a33_5 e :=
  gap_iff check_69c4d6e20a33_5 e
example : tests check_69c4d6e20a33_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第四条（节选）　市和区、县人民政府应当加强对养犬管理工作的领导。
加强工作
-/
def check_bd4abe27c286_4 : Rule := ⟨"市和区、县人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_bd4abe27c286_4 (e : Evidence) :
    review check_bd4abe27c286_4 e = .missing ↔ gap check_bd4abe27c286_4 e :=
  gap_iff check_bd4abe27c286_4 e
example : tests check_bd4abe27c286_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第七条（节选）　市、区人民代表大会及其常务委员会和乡镇人民代表大会应当加强对农村集体资产相关法律、法规实施情况的监督检查。
加强工作
-/
def check_9bb66f7a66d1_7 : Rule := ⟨"市、区人民代表大会及其常务委员会和乡镇人民代表大会", .strengthen, "对农村集体资产相关法律、法规实施情况的监督检查"⟩
theorem rule_9bb66f7a66d1_7 (e : Evidence) :
    review check_9bb66f7a66d1_7 e = .missing ↔ gap check_9bb66f7a66d1_7 e :=
  gap_iff check_9bb66f7a66d1_7 e
example : tests check_9bb66f7a66d1_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第三十七条（节选）　市运输管理处、市交通执法总队、区运输管理机构和区交通执法机构应当加强对出租汽车的监督和检查。
加强工作
-/
def check_b73823c17155_37 : Rule := ⟨"市运输管理处、市交通执法总队、区运输管理机构和区交通执法机构", .strengthen, "对出租汽车的监督和检查"⟩
theorem rule_b73823c17155_37 (e : Evidence) :
    review check_b73823c17155_37 e = .missing ↔ gap check_b73823c17155_37 e :=
  gap_iff check_b73823c17155_37 e
example : tests check_b73823c17155_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第十八条（节选）　市人大常委会应当加强对人大基层立法联系点工作的组织领导，
加强工作
-/
def check_6922a75821e5_18 : Rule := ⟨"市人大常委会", .strengthen, "对人大基层立法联系点工作的组织领导"⟩
theorem rule_6922a75821e5_18 (e : Evidence) :
    review check_6922a75821e5_18 e = .missing ↔ gap check_6922a75821e5_18 e :=
  gap_iff check_6922a75821e5_18 e
example : tests check_6922a75821e5_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第十六条（节选）　相关部门应当加强对预收资金管理工作的指导和协调。
加强工作
-/
def check_99fe222c87bb_16 : Rule := ⟨"相关部门", .strengthen, "对预收资金管理工作的指导和协调"⟩
theorem rule_99fe222c87bb_16 (e : Evidence) :
    review check_99fe222c87bb_16 e = .missing ↔ gap check_99fe222c87bb_16 e :=
  gap_iff check_99fe222c87bb_16 e
example : tests check_99fe222c87bb_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第三十五条（节选）　市农业农村部门应当加强对农业农村绿色转型的指导、推动和监督，
加强工作
-/
def check_0805a830aefd_35 : Rule := ⟨"市农业农村部门", .strengthen, "对农业农村绿色转型的指导、推动和监督"⟩
theorem rule_0805a830aefd_35 (e : Evidence) :
    review check_0805a830aefd_35 e = .missing ↔ gap check_0805a830aefd_35 e :=
  gap_iff check_0805a830aefd_35 e
example : tests check_0805a830aefd_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第五条（节选）　市、区人民政府应当加强对规划工作的组织领导，
加强工作
-/
def check_0cdb7b1f3301_5 : Rule := ⟨"市、区人民政府", .strengthen, "对规划工作的组织领导"⟩
theorem rule_0cdb7b1f3301_5 (e : Evidence) :
    review check_0cdb7b1f3301_5 e = .missing ↔ gap check_0cdb7b1f3301_5 e :=
  gap_iff check_0cdb7b1f3301_5 e
example : tests check_0cdb7b1f3301_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第二十三条（节选）　市、区相关部门应当加强对更新统筹主体编制区域更新方案的指导。
加强工作
-/
def check_6b4826a0ef79_23 : Rule := ⟨"市、区相关部门", .strengthen, "对更新统筹主体编制区域更新方案的指导"⟩
theorem rule_6b4826a0ef79_23 (e : Evidence) :
    review check_6b4826a0ef79_23 e = .missing ↔ gap check_6b4826a0ef79_23 e :=
  gap_iff check_6b4826a0ef79_23 e
example : tests check_6b4826a0ef79_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五十一条（节选）　市、区人民政府应当加强对本行政区域内城市更新活动的监督；
加强工作
-/
def check_6b4826a0ef79_51 : Rule := ⟨"市、区人民政府", .strengthen, "对本行政区域内城市更新活动的监督"⟩
theorem rule_6b4826a0ef79_51 (e : Evidence) :
    review check_6b4826a0ef79_51 e = .missing ↔ gap check_6b4826a0ef79_51 e :=
  gap_iff check_6b4826a0ef79_51 e
example : tests check_6b4826a0ef79_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第三十五条（节选）　市和区人民政府应当加强对城市管理行政综合执法工作的监督，
加强工作
-/
def check_36f69333fd7f_35 : Rule := ⟨"市和区人民政府", .strengthen, "对城市管理行政综合执法工作的监督"⟩
theorem rule_36f69333fd7f_35 (e : Evidence) :
    review check_36f69333fd7f_35 e = .missing ↔ gap check_36f69333fd7f_35 e :=
  gap_iff check_36f69333fd7f_35 e
example : tests check_36f69333fd7f_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第四十二条（节选）　交通行政管理部门应当加强对机动车维修单位的监督管理。
加强工作
-/
def check_8cf39f0bccc5_42 : Rule := ⟨"交通行政管理部门", .strengthen, "对机动车维修单位的监督管理"⟩
theorem rule_8cf39f0bccc5_42 (e : Evidence) :
    review check_8cf39f0bccc5_42 e = .missing ↔ gap check_8cf39f0bccc5_42 e :=
  gap_iff check_8cf39f0bccc5_42 e
example : tests check_8cf39f0bccc5_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第十二条（节选）　国家机关、群团组织、基层群众性自治组织应当开展保障妇女合法权益的宣传教育和公益活动。
开展活动
-/
def check_60170d42a2fb_12 : Rule := ⟨"国家机关、群团组织、基层群众性自治组织", .conduct, "保障妇女合法权益的宣传教育和公益活动"⟩
theorem rule_60170d42a2fb_12 (e : Evidence) :
    review check_60170d42a2fb_12 e = .missing ↔ gap check_60170d42a2fb_12 e :=
  gap_iff check_60170d42a2fb_12 e
example : tests check_60170d42a2fb_12 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第四十八条（节选）　市、区人民代表大会常务委员会应当加强同本行政区域内的代表的联系，
加强工作
-/
def check_862463fa6200_48 : Rule := ⟨"市、区人民代表大会常务委员会", .strengthen, "同本行政区域内的代表的联系"⟩
theorem rule_862463fa6200_48 (e : Evidence) :
    review check_862463fa6200_48 e = .missing ↔ gap check_862463fa6200_48 e :=
  gap_iff check_862463fa6200_48 e
example : tests check_862463fa6200_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第四十五条（节选）　市场监管部门应当组织开展农民专业合作社年报信息随机抽查。
组织开展活动
-/
def check_e04cbaf9dbe2_45 : Rule := ⟨"市场监管部门", .organizeConduct, "农民专业合作社年报信息随机抽查"⟩
theorem rule_e04cbaf9dbe2_45 (e : Evidence) :
    review check_e04cbaf9dbe2_45 e = .missing ↔ gap check_e04cbaf9dbe2_45 e :=
  gap_iff check_e04cbaf9dbe2_45 e
example : tests check_e04cbaf9dbe2_45 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第四条（节选）　市和区、县人民政府应当加强对国家通用语言文字工作的领导，
加强工作
-/
def check_073535fbf1cb_4 : Rule := ⟨"市和区、县人民政府", .strengthen, "对国家通用语言文字工作的领导"⟩
theorem rule_073535fbf1cb_4 (e : Evidence) :
    review check_073535fbf1cb_4 e = .missing ↔ gap check_073535fbf1cb_4 e :=
  gap_iff check_073535fbf1cb_4 e
example : tests check_073535fbf1cb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第十七条（节选）　市和区人民政府及其相关部门、有关单位应当加强对应急救援队伍职业技能的培训，
加强工作
-/
def check_65cd11a7a5ee_17 : Rule := ⟨"市和区人民政府及其相关部门、有关单位", .strengthen, "对应急救援队伍职业技能的培训"⟩
theorem rule_65cd11a7a5ee_17 (e : Evidence) :
    review check_65cd11a7a5ee_17 e = .missing ↔ gap check_65cd11a7a5ee_17 e :=
  gap_iff check_65cd11a7a5ee_17 e
example : tests check_65cd11a7a5ee_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第三十三条（节选）　市、区人民政府应当加强公共就业服务机构和公共人才服务机构的建设，
加强工作
-/
def check_cec54cbf2876_33 : Rule := ⟨"市、区人民政府", .strengthen, "公共就业服务机构和公共人才服务机构的建设"⟩
theorem rule_cec54cbf2876_33 (e : Evidence) :
    review check_cec54cbf2876_33 e = .missing ↔ gap check_cec54cbf2876_33 e :=
  gap_iff check_cec54cbf2876_33 e
example : tests check_cec54cbf2876_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第二十六条（节选）　居民委员会应当组织居民参与社会治安综合治理，
组织活动
-/
def check_142b5a1330fc_26 : Rule := ⟨"居民委员会", .organize, "居民参与社会治安综合治理"⟩
theorem rule_142b5a1330fc_26 (e : Evidence) :
    review check_142b5a1330fc_26 e = .missing ↔ gap check_142b5a1330fc_26 e :=
  gap_iff check_142b5a1330fc_26 e
example : tests check_142b5a1330fc_26 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第四十条（节选）　绿化市容、水务部门以及街道办事处、乡镇人民政府应当加强支路、街巷里弄内通道、村内通道清扫保洁质量以及乡镇管理水域保洁质量的监督。
加强工作
-/
def check_99d08ad3a950_40 : Rule := ⟨"绿化市容、水务部门以及街道办事处、乡镇人民政府", .strengthen, "支路、街巷里弄内通道、村内通道清扫保洁质量以及乡镇管理水域保洁质量的监督"⟩
theorem rule_99d08ad3a950_40 (e : Evidence) :
    review check_99d08ad3a950_40 e = .missing ↔ gap check_99d08ad3a950_40 e :=
  gap_iff check_99d08ad3a950_40 e
example : tests check_99d08ad3a950_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第二条（节选）　市人民政府应当加强对本级国库的管理和监督，
加强工作
-/
def check_ac82bcee2ac5_2 : Rule := ⟨"市人民政府", .strengthen, "对本级国库的管理和监督"⟩
theorem rule_ac82bcee2ac5_2 (e : Evidence) :
    review check_ac82bcee2ac5_2 e = .missing ↔ gap check_ac82bcee2ac5_2 e :=
  gap_iff check_ac82bcee2ac5_2 e
example : tests check_ac82bcee2ac5_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第四条（节选）　市和区人民政府应当加强对急救医疗服务工作的领导，
加强工作
-/
def check_28c4a859cadc_4 : Rule := ⟨"市和区人民政府", .strengthen, "对急救医疗服务工作的领导"⟩
theorem rule_28c4a859cadc_4 (e : Evidence) :
    review check_28c4a859cadc_4 e = .missing ↔ gap check_28c4a859cadc_4 e :=
  gap_iff check_28c4a859cadc_4 e
example : tests check_28c4a859cadc_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第四十二条（节选）　市、区人民政府及其有关部门应当加强慈善文化建设，
加强工作
-/
def check_c72788648042_42 : Rule := ⟨"市、区人民政府及其有关部门", .strengthen, "慈善文化建设"⟩
theorem rule_c72788648042_42 (e : Evidence) :
    review check_c72788648042_42 e = .missing ↔ gap check_c72788648042_42 e :=
  gap_iff check_c72788648042_42 e
example : tests check_c72788648042_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第十九条（节选）　公民、法人和其他组织应当加强对拥有的技术的自我保护。
加强工作
-/
def check_2c0142faf49a_19 : Rule := ⟨"公民、法人和其他组织", .strengthen, "对拥有的技术的自我保护"⟩
theorem rule_2c0142faf49a_19 (e : Evidence) :
    review check_2c0142faf49a_19 e = .missing ↔ gap check_2c0142faf49a_19 e :=
  gap_iff check_2c0142faf49a_19 e
example : tests check_2c0142faf49a_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第五条（节选）　市发展改革、经济信息化、财政、交通、市场监管、人力资源社会保障、地方金融监管、科技、统计、文化旅游、体育、公安、知识产权、网信等部门应当加强协作配合，
加强工作
-/
def check_3fad0a1087d9_5 : Rule := ⟨"市发展改革、经济信息化、财政、交通、市场监管、人力资源社会保障、地方金融监管、科技、统计、文化旅游、体育、公安、知识产权、网信等部门", .strengthen, "协作配合"⟩
theorem rule_3fad0a1087d9_5 (e : Evidence) :
    review check_3fad0a1087d9_5 e = .missing ↔ gap check_3fad0a1087d9_5 e :=
  gap_iff check_3fad0a1087d9_5 e
example : tests check_3fad0a1087d9_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第十四条（节选）　中国（上海）自由贸易试验区及临港新片区、虹桥国际中央商务区等区域的管理机构应当加强离岸贸易信息平台建设，
加强工作
-/
def check_3fad0a1087d9_14 : Rule := ⟨"中国（上海）自由贸易试验区及临港新片区、虹桥国际中央商务区等区域的管理机构", .strengthen, "离岸贸易信息平台建设"⟩
theorem rule_3fad0a1087d9_14 (e : Evidence) :
    review check_3fad0a1087d9_14 e = .missing ↔ gap check_3fad0a1087d9_14 e :=
  gap_iff check_3fad0a1087d9_14 e
example : tests check_3fad0a1087d9_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第二十二条（节选）　市商务、新闻出版、电影、文化旅游、体育等部门应当加强国际传播能力建设，
加强工作
-/
def check_3fad0a1087d9_22 : Rule := ⟨"市商务、新闻出版、电影、文化旅游、体育等部门", .strengthen, "国际传播能力建设"⟩
theorem rule_3fad0a1087d9_22 (e : Evidence) :
    review check_3fad0a1087d9_22 e = .missing ↔ gap check_3fad0a1087d9_22 e :=
  gap_iff check_3fad0a1087d9_22 e
example : tests check_3fad0a1087d9_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第七条（节选）　市人民政府应当加强统筹协调，
加强工作
-/
def check_4201e9beaee2_7 : Rule := ⟨"市人民政府", .strengthen, "统筹协调"⟩
theorem rule_4201e9beaee2_7 (e : Evidence) :
    review check_4201e9beaee2_7 e = .missing ↔ gap check_4201e9beaee2_7 e :=
  gap_iff check_4201e9beaee2_7 e
example : tests check_4201e9beaee2_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第五十七条（节选）　市相关主管部门应当组织相关行业协会等制订数据交易价格评估导则，
组织活动
-/
def check_73ae098bb7c2_57 : Rule := ⟨"市相关主管部门", .organize, "相关行业协会等制订数据交易价格评估导则"⟩
theorem rule_73ae098bb7c2_57 (e : Evidence) :
    review check_73ae098bb7c2_57 e = .missing ↔ gap check_73ae098bb7c2_57 e :=
  gap_iff check_73ae098bb7c2_57 e
example : tests check_73ae098bb7c2_57 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第十四条（节选）　旅游行政管理部门应当组织建立旅游监测和旅游公共信息服务平台，
组织活动
-/
def check_e522a675232f_14 : Rule := ⟨"旅游行政管理部门", .organize, "建立旅游监测和旅游公共信息服务平台"⟩
theorem rule_e522a675232f_14 (e : Evidence) :
    review check_e522a675232f_14 e = .missing ↔ gap check_e522a675232f_14 e :=
  gap_iff check_e522a675232f_14 e
example : tests check_e522a675232f_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第二十三条（节选）　区旅游、农业行政管理部门应当加强乡村旅游的推介，
加强工作
-/
def check_e522a675232f_23 : Rule := ⟨"区旅游、农业行政管理部门", .strengthen, "乡村旅游的推介"⟩
theorem rule_e522a675232f_23 (e : Evidence) :
    review check_e522a675232f_23 e = .missing ↔ gap check_e522a675232f_23 e :=
  gap_iff check_e522a675232f_23 e
example : tests check_e522a675232f_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第二十条（节选）　发展改革、经济信息化、生态环境等部门应当加强对产业园区循环化改造的指导和监督。
加强工作
-/
def check_041a6a6c507b_20 : Rule := ⟨"发展改革、经济信息化、生态环境等部门", .strengthen, "对产业园区循环化改造的指导和监督"⟩
theorem rule_041a6a6c507b_20 (e : Evidence) :
    review check_041a6a6c507b_20 e = .missing ↔ gap check_041a6a6c507b_20 e :=
  gap_iff check_041a6a6c507b_20 e
example : tests check_041a6a6c507b_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第二十一条（节选）　施工单位应当组织编制施工现场建筑垃圾减量化专项方案，
组织活动
-/
def check_041a6a6c507b_21 : Rule := ⟨"施工单位", .organize, "编制施工现场建筑垃圾减量化专项方案"⟩
theorem rule_041a6a6c507b_21 (e : Evidence) :
    review check_041a6a6c507b_21 e = .missing ↔ gap check_041a6a6c507b_21 e :=
  gap_iff check_041a6a6c507b_21 e
example : tests check_041a6a6c507b_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第三十一条（节选）　各级机关应当加强机关食堂餐饮节约和会议、培训、接待等公务活动用餐管理，
加强工作
-/
def check_374ee63cd649_31 : Rule := ⟨"各级机关", .strengthen, "机关食堂餐饮节约和会议、培训、接待等公务活动用餐管理"⟩
theorem rule_374ee63cd649_31 (e : Evidence) :
    review check_374ee63cd649_31 e = .missing ↔ gap check_374ee63cd649_31 e :=
  gap_iff check_374ee63cd649_31 e
example : tests check_374ee63cd649_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第二十四条（节选）　市标准化行政主管部门和有关行政管理部门应当加强标准化专业人才、管理人才的培养和教育培训，
加强工作
-/
def check_d4b3f4024383_24 : Rule := ⟨"市标准化行政主管部门和有关行政管理部门", .strengthen, "标准化专业人才、管理人才的培养和教育培训"⟩
theorem rule_d4b3f4024383_24 (e : Evidence) :
    review check_d4b3f4024383_24 e = .missing ↔ gap check_d4b3f4024383_24 e :=
  gap_iff check_d4b3f4024383_24 e
example : tests check_d4b3f4024383_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第二十一条（节选）　机关、团体、企业事业单位和其他组织应当加强涉及民生、政务、经济、文化、人事等专业档案的管理，
加强工作
-/
def check_d5645e67f5b6_21 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "涉及民生、政务、经济、文化、人事等专业档案的管理"⟩
theorem rule_d5645e67f5b6_21 (e : Evidence) :
    review check_d5645e67f5b6_21 e = .missing ↔ gap check_d5645e67f5b6_21 e :=
  gap_iff check_d5645e67f5b6_21 e
example : tests check_d5645e67f5b6_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第四条（节选）　市、区人民政府应当加强对本行政区域气象工作的领导，
加强工作
-/
def check_3d1bc764b829_4 : Rule := ⟨"市、区人民政府", .strengthen, "对本行政区域气象工作的领导"⟩
theorem rule_3d1bc764b829_4 (e : Evidence) :
    review check_3d1bc764b829_4 e = .missing ↔ gap check_3d1bc764b829_4 e :=
  gap_iff check_3d1bc764b829_4 e
example : tests check_3d1bc764b829_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第三十条（节选）　气象主管机构应当组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证。
组织活动
-/
def check_3d1bc764b829_30 : Rule := ⟨"气象主管机构", .organize, "对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证"⟩
theorem rule_3d1bc764b829_30 (e : Evidence) :
    review check_3d1bc764b829_30 e = .missing ↔ gap check_3d1bc764b829_30 e :=
  gap_iff check_3d1bc764b829_30 e
example : tests check_3d1bc764b829_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第四条（节选）　市、区人民政府应当加强对水上搜救工作的领导，
加强工作
-/
def check_c2f81e80b2e6_4 : Rule := ⟨"市、区人民政府", .strengthen, "对水上搜救工作的领导"⟩
theorem rule_c2f81e80b2e6_4 (e : Evidence) :
    review check_c2f81e80b2e6_4 e = .missing ↔ gap check_c2f81e80b2e6_4 e :=
  gap_iff check_c2f81e80b2e6_4 e
example : tests check_c2f81e80b2e6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第九条（节选）　市、区人民政府及有关部门应当加强水上搜救的宣传教育，
加强工作
-/
def check_c2f81e80b2e6_9 : Rule := ⟨"市、区人民政府及有关部门", .strengthen, "水上搜救的宣传教育"⟩
theorem rule_c2f81e80b2e6_9 (e : Evidence) :
    review check_c2f81e80b2e6_9 e = .missing ↔ gap check_c2f81e80b2e6_9 e :=
  gap_iff check_c2f81e80b2e6_9 e
example : tests check_c2f81e80b2e6_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第二十条（节选）　市测绘管理部门应当组织编制统一的地下综合管线图。
组织活动
-/
def check_8babb139263a_20 : Rule := ⟨"市测绘管理部门", .organize, "编制统一的地下综合管线图"⟩
theorem rule_8babb139263a_20 (e : Evidence) :
    review check_8babb139263a_20 e = .missing ↔ gap check_8babb139263a_20 e :=
  gap_iff check_8babb139263a_20 e
example : tests check_8babb139263a_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第二十三条（节选）　市测绘管理部门应当组织编制地形、地籍合一的地形图，
组织活动
-/
def check_8babb139263a_23 : Rule := ⟨"市测绘管理部门", .organize, "编制地形、地籍合一的地形图"⟩
theorem rule_8babb139263a_23 (e : Evidence) :
    review check_8babb139263a_23 e = .missing ↔ gap check_8babb139263a_23 e :=
  gap_iff check_8babb139263a_23 e
example : tests check_8babb139263a_23 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第四十条（节选）　公共交通运营单位应当加强对工作人员的消防安全培训，
加强工作
-/
def check_7fa2c991aff9_40 : Rule := ⟨"公共交通运营单位", .strengthen, "对工作人员的消防安全培训"⟩
theorem rule_7fa2c991aff9_40 (e : Evidence) :
    review check_7fa2c991aff9_40 e = .missing ↔ gap check_7fa2c991aff9_40 e :=
  gap_iff check_7fa2c991aff9_40 e
example : tests check_7fa2c991aff9_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第六条（节选）　市和区、县人民政府应当加强尊重少数民族风俗习惯的宣传、教育。
加强工作
-/
def check_75d74e810280_6 : Rule := ⟨"市和区、县人民政府", .strengthen, "尊重少数民族风俗习惯的宣传、教育"⟩
theorem rule_75d74e810280_6 (e : Evidence) :
    review check_75d74e810280_6 e = .missing ↔ gap check_75d74e810280_6 e :=
  gap_iff check_75d74e810280_6 e
example : tests check_75d74e810280_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第四十八条（节选）　住房城乡建设管理部门与发展改革、规划资源、市场监管、交通、商务、房屋管理、公安、应急、城管执法、消防救援等部门和机构应当加强工作联动，
加强工作
-/
def check_177d5a71248a_48 : Rule := ⟨"住房城乡建设管理部门与发展改革、规划资源、市场监管、交通、商务、房屋管理、公安、应急、城管执法、消防救援等部门和机构", .strengthen, "工作联动"⟩
theorem rule_177d5a71248a_48 (e : Evidence) :
    review check_177d5a71248a_48 e = .missing ↔ gap check_177d5a71248a_48 e :=
  gap_iff check_177d5a71248a_48 e
example : tests check_177d5a71248a_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第四条（节选）　市、区人民政府应当加强对本行政区域爱国卫生与健康促进工作的领导，
加强工作
-/
def check_998b11a0c8b4_4 : Rule := ⟨"市、区人民政府", .strengthen, "对本行政区域爱国卫生与健康促进工作的领导"⟩
theorem rule_998b11a0c8b4_4 (e : Evidence) :
    review check_998b11a0c8b4_4 e = .missing ↔ gap check_998b11a0c8b4_4 e :=
  gap_iff check_998b11a0c8b4_4 e
example : tests check_998b11a0c8b4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第三十条（节选）　各级人民政府及有关部门应当加强社会心理服务体系建设，
加强工作
-/
def check_998b11a0c8b4_30 : Rule := ⟨"各级人民政府及有关部门", .strengthen, "社会心理服务体系建设"⟩
theorem rule_998b11a0c8b4_30 (e : Evidence) :
    review check_998b11a0c8b4_30 e = .missing ↔ gap check_998b11a0c8b4_30 e :=
  gap_iff check_998b11a0c8b4_30 e
example : tests check_998b11a0c8b4_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第二十九条（节选）　市机关事务管理部门应当加强对国家机关和事业单位推进绿色办公的指导。
加强工作
-/
def check_5065a928fc91_29 : Rule := ⟨"市机关事务管理部门", .strengthen, "对国家机关和事业单位推进绿色办公的指导"⟩
theorem rule_5065a928fc91_29 (e : Evidence) :
    review check_5065a928fc91_29 e = .missing ↔ gap check_5065a928fc91_29 e :=
  gap_iff check_5065a928fc91_29 e
example : tests check_5065a928fc91_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第四条（节选）　市、区人民政府应当加强对知识产权保护工作的领导，
加强工作
-/
def check_e20ebd3c05f8_4 : Rule := ⟨"市、区人民政府", .strengthen, "对知识产权保护工作的领导"⟩
theorem rule_e20ebd3c05f8_4 (e : Evidence) :
    review check_e20ebd3c05f8_4 e = .missing ↔ gap check_e20ebd3c05f8_4 e :=
  gap_iff check_e20ebd3c05f8_4 e
example : tests check_e20ebd3c05f8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第十五条（节选）　知识产权相关管理部门应当加强对知识产权发展现状、趋势和竞争态势的监测、研究，
加强工作
-/
def check_e20ebd3c05f8_15 : Rule := ⟨"知识产权相关管理部门", .strengthen, "对知识产权发展现状、趋势和竞争态势的监测、研究"⟩
theorem rule_e20ebd3c05f8_15 (e : Evidence) :
    review check_e20ebd3c05f8_15 e = .missing ↔ gap check_e20ebd3c05f8_15 e :=
  gap_iff check_e20ebd3c05f8_15 e
example : tests check_e20ebd3c05f8_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第二十九条（节选）　人民法院应当加强知识产权诉讼指引。
加强工作
-/
def check_e20ebd3c05f8_29 : Rule := ⟨"人民法院", .strengthen, "知识产权诉讼指引"⟩
theorem rule_e20ebd3c05f8_29 (e : Evidence) :
    review check_e20ebd3c05f8_29 e = .missing ↔ gap check_e20ebd3c05f8_29 e :=
  gap_iff check_e20ebd3c05f8_29 e
example : tests check_e20ebd3c05f8_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第四十二条（节选）　农业农村、林业部门应当加强对种子质量的监督管理，
加强工作
-/
def check_9e25e61ea8fc_42 : Rule := ⟨"农业农村、林业部门", .strengthen, "对种子质量的监督管理"⟩
theorem rule_9e25e61ea8fc_42 (e : Evidence) :
    review check_9e25e61ea8fc_42 e = .missing ↔ gap check_9e25e61ea8fc_42 e :=
  gap_iff check_9e25e61ea8fc_42 e
example : tests check_9e25e61ea8fc_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第四十三条（节选）　农业农村、林业部门应当加强种子执法，
加强工作
-/
def check_9e25e61ea8fc_43 : Rule := ⟨"农业农村、林业部门", .strengthen, "种子执法"⟩
theorem rule_9e25e61ea8fc_43 (e : Evidence) :
    review check_9e25e61ea8fc_43 e = .missing ↔ gap check_9e25e61ea8fc_43 e :=
  gap_iff check_9e25e61ea8fc_43 e
example : tests check_9e25e61ea8fc_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第四条（节选）　市、区人民政府应当加强对科普工作的领导，
加强工作
-/
def check_0001d21d3106_4 : Rule := ⟨"市、区人民政府", .strengthen, "对科普工作的领导"⟩
theorem rule_0001d21d3106_4 (e : Evidence) :
    review check_0001d21d3106_4 e = .missing ↔ gap check_0001d21d3106_4 e :=
  gap_iff check_0001d21d3106_4 e
example : tests check_0001d21d3106_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三十八条（节选）　市、区住房城乡建设管理部门以及其他有关部门应当加强对绿色建筑质量和安全的监督管理，
加强工作
-/
def check_83b95ecc25f1_38 : Rule := ⟨"市、区住房城乡建设管理部门以及其他有关部门", .strengthen, "对绿色建筑质量和安全的监督管理"⟩
theorem rule_83b95ecc25f1_38 (e : Evidence) :
    review check_83b95ecc25f1_38 e = .missing ↔ gap check_83b95ecc25f1_38 e :=
  gap_iff check_83b95ecc25f1_38 e
example : tests check_83b95ecc25f1_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第四条（节选）　市、区人民政府应当加强对船舶污染防治工作的领导，
加强工作
-/
def check_9a97b3fe4cc8_4 : Rule := ⟨"市、区人民政府", .strengthen, "对船舶污染防治工作的领导"⟩
theorem rule_9a97b3fe4cc8_4 (e : Evidence) :
    review check_9a97b3fe4cc8_4 e = .missing ↔ gap check_9a97b3fe4cc8_4 e :=
  gap_iff check_9a97b3fe4cc8_4 e
example : tests check_9a97b3fe4cc8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第五条（节选）　市、区人民政府应当加强对节水工作的组织领导，
加强工作
-/
def check_00e95d6e8d64_5 : Rule := ⟨"市、区人民政府", .strengthen, "对节水工作的组织领导"⟩
theorem rule_00e95d6e8d64_5 (e : Evidence) :
    review check_00e95d6e8d64_5 e = .missing ↔ gap check_00e95d6e8d64_5 e :=
  gap_iff check_00e95d6e8d64_5 e
example : tests check_00e95d6e8d64_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第十四条（节选）　水务部门应当加强对节水设施建设的指导和服务。
加强工作
-/
def check_00e95d6e8d64_14 : Rule := ⟨"水务部门", .strengthen, "对节水设施建设的指导和服务"⟩
theorem rule_00e95d6e8d64_14 (e : Evidence) :
    review check_00e95d6e8d64_14 e = .missing ↔ gap check_00e95d6e8d64_14 e :=
  gap_iff check_00e95d6e8d64_14 e
example : tests check_00e95d6e8d64_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第二十二条（节选）　工业、服务业等行业的用水单位应当加强内部用水管理，
加强工作
-/
def check_00e95d6e8d64_22 : Rule := ⟨"工业、服务业等行业的用水单位", .strengthen, "内部用水管理"⟩
theorem rule_00e95d6e8d64_22 (e : Evidence) :
    review check_00e95d6e8d64_22 e = .missing ↔ gap check_00e95d6e8d64_22 e :=
  gap_iff check_00e95d6e8d64_22 e
example : tests check_00e95d6e8d64_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第六条（节选）　本市各级人民政府及其相关部门、能源生产经营单位应当加强节能宣传，
加强工作
-/
def check_0ed908e1adff_6 : Rule := ⟨"本市各级人民政府及其相关部门、能源生产经营单位", .strengthen, "节能宣传"⟩
theorem rule_0ed908e1adff_6 (e : Evidence) :
    review check_0ed908e1adff_6 e = .missing ↔ gap check_0ed908e1adff_6 e :=
  gap_iff check_0ed908e1adff_6 e
example : tests check_0ed908e1adff_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第二十七条（节选）　市药品监管部门应当加强对商业规模批次药品上市的监督管理。
加强工作
-/
def check_0b9a2e7e1cb4_27 : Rule := ⟨"市药品监管部门", .strengthen, "对商业规模批次药品上市的监督管理"⟩
theorem rule_0b9a2e7e1cb4_27 (e : Evidence) :
    review check_0b9a2e7e1cb4_27 e = .missing ↔ gap check_0b9a2e7e1cb4_27 e :=
  gap_iff check_0b9a2e7e1cb4_27 e
example : tests check_0b9a2e7e1cb4_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第二条（节选）　区人民政府应当加强街道办事处的组织建设、制度建设、队伍建设，
加强工作
-/
def check_bc3d8a37042e_2 : Rule := ⟨"区人民政府", .strengthen, "街道办事处的组织建设、制度建设、队伍建设"⟩
theorem rule_bc3d8a37042e_2 (e : Evidence) :
    review check_bc3d8a37042e_2 e = .missing ↔ gap check_bc3d8a37042e_2 e :=
  gap_iff check_bc3d8a37042e_2 e
example : tests check_bc3d8a37042e_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第四条（节选）　市、区人民政府应当加强对野生动物保护工作的领导，
加强工作
-/
def check_60f84f94d5f0_4 : Rule := ⟨"市、区人民政府", .strengthen, "对野生动物保护工作的领导"⟩
theorem rule_60f84f94d5f0_4 (e : Evidence) :
    review check_60f84f94d5f0_4 e = .missing ↔ gap check_60f84f94d5f0_4 e :=
  gap_iff check_60f84f94d5f0_4 e
example : tests check_60f84f94d5f0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第九条（节选）　铁路安全监管部门以及其他有关部门、铁路运输企业应当加强铁路安全宣传教育，
加强工作
-/
def check_3e5067337c17_9 : Rule := ⟨"铁路安全监管部门以及其他有关部门、铁路运输企业", .strengthen, "铁路安全宣传教育"⟩
theorem rule_3e5067337c17_9 (e : Evidence) :
    review check_3e5067337c17_9 e = .missing ↔ gap check_3e5067337c17_9 e :=
  gap_iff check_3e5067337c17_9 e
example : tests check_3e5067337c17_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第三十三条（节选）　市和区、县人民政府应当组织文化行政管理部门和其他有关部门，
组织活动
-/
def check_866ab8169fa6_33 : Rule := ⟨"市和区、县人民政府", .organize, "文化行政管理部门和其他有关部门"⟩
theorem rule_866ab8169fa6_33 (e : Evidence) :
    review check_866ab8169fa6_33 e = .missing ↔ gap check_866ab8169fa6_33 e :=
  gap_iff check_866ab8169fa6_33 e
example : tests check_866ab8169fa6_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第十四条（节选）　社会工作服务机构、专门评估机构等专业服务机构应当加强专业能力建设，
加强工作
-/
def check_861079669184_14 : Rule := ⟨"社会工作服务机构、专门评估机构等专业服务机构", .strengthen, "专业能力建设"⟩
theorem rule_861079669184_14 (e : Evidence) :
    review check_861079669184_14 e = .missing ↔ gap check_861079669184_14 e :=
  gap_iff check_861079669184_14 e
example : tests check_861079669184_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第五十三条（节选）　人民法院应当加强少年法庭建设，
加强工作
-/
def check_861079669184_53 : Rule := ⟨"人民法院", .strengthen, "少年法庭建设"⟩
theorem rule_861079669184_53 (e : Evidence) :
    review check_861079669184_53 e = .missing ↔ gap check_861079669184_53 e :=
  gap_iff check_861079669184_53 e
example : tests check_861079669184_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第二十八条（节选）　水务部门应当加强对防汛墙创新性改造的指导和监督。
加强工作
-/
def check_4eb9d9312d05_28 : Rule := ⟨"水务部门", .strengthen, "对防汛墙创新性改造的指导和监督"⟩
theorem rule_4eb9d9312d05_28 (e : Evidence) :
    review check_4eb9d9312d05_28 e = .missing ↔ gap check_4eb9d9312d05_28 e :=
  gap_iff check_4eb9d9312d05_28 e
example : tests check_4eb9d9312d05_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第四十条（节选）　沿岸区人民政府以及镇人民政府、街道办事处所属的城市运行管理机构应当加强滨水公共空间内设施的巡查工作；
加强工作
-/
def check_4eb9d9312d05_40 : Rule := ⟨"沿岸区人民政府以及镇人民政府、街道办事处所属的城市运行管理机构", .strengthen, "滨水公共空间内设施的巡查工作"⟩
theorem rule_4eb9d9312d05_40 (e : Evidence) :
    review check_4eb9d9312d05_40 e = .missing ↔ gap check_4eb9d9312d05_40 e :=
  gap_iff check_4eb9d9312d05_40 e
example : tests check_4eb9d9312d05_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

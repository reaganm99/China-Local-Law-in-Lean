import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第十五条（节选）　承担科学技术计划项目和得到扶持的组织或者个人，应当按照国家和自治区有关规定使用财政性科学技术经费。
依指定依据办理
-/
def check_455e1f8db19a_15 : Rule := ⟨.basis, "承担科学技术计划项目和得到扶持的组织或者个人，", "按照国家和自治区有关规定", "使用财政性科学技术经费"⟩
theorem rule_455e1f8db19a_15 (e : Evidence) :
    review check_455e1f8db19a_15 e = .complete ↔ fulfilled check_455e1f8db19a_15 e :=
  complete_iff check_455e1f8db19a_15 e
example : tests check_455e1f8db19a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第三十八条（节选）　盟行政公署和设区的市级以上人民政府应当及时足额落实地方政府粮食储备规模，
及时办理
-/
def check_feef28811da8_38 : Rule := ⟨.time, "盟行政公署和设区的市级以上人民政府", "及时", "足额落实地方政府粮食储备规模"⟩
theorem rule_feef28811da8_38 (e : Evidence) :
    review check_feef28811da8_38 e = .complete ↔ fulfilled check_feef28811da8_38 e :=
  complete_iff check_feef28811da8_38 e
example : tests check_feef28811da8_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第四十九条（节选）　旗县级以上人民政府按照权限确认出现粮食应急状态的，应当及时启动应急响应，
及时办理
-/
def check_feef28811da8_49 : Rule := ⟨.time, "旗县级以上人民政府按照权限确认出现粮食应急状态的，", "及时", "启动应急响应"⟩
theorem rule_feef28811da8_49 (e : Evidence) :
    review check_feef28811da8_49 e = .complete ↔ fulfilled check_feef28811da8_49 e :=
  complete_iff check_feef28811da8_49 e
example : tests check_feef28811da8_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第五十九条（节选）　旗县级以上人民政府有关部门履行监督检查职责，发现公职人员涉嫌职务违法或者职务犯罪的问题线索，应当及时移送监察机关，
及时办理
-/
def check_feef28811da8_59 : Rule := ⟨.time, "旗县级以上人民政府有关部门履行监督检查职责，发现公职人员涉嫌职务违法或者职务犯罪的问题线索，", "及时", "移送监察机关"⟩
theorem rule_feef28811da8_59 (e : Evidence) :
    review check_feef28811da8_59 e = .complete ↔ fulfilled check_feef28811da8_59 e :=
  complete_iff check_feef28811da8_59 e
example : tests check_feef28811da8_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第二十七条（节选）　疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全危险的，其近亲属、所在单位、当地公安机关应当立即采取措施予以制止，
立即办理
-/
def check_b498fa8ea938_27 : Rule := ⟨.time, "疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全危险的，其近亲属、所在单位、当地公安机关", "立即", "采取措施予以制止"⟩
theorem rule_b498fa8ea938_27 (e : Evidence) :
    review check_b498fa8ea938_27 e = .complete ↔ fulfilled check_b498fa8ea938_27 e :=
  complete_iff check_b498fa8ea938_27 e
example : tests check_b498fa8ea938_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第三十二条（节选）　社区卫生服务机构、苏木乡镇卫生院、嘎查村卫生室应当及时对精神障碍患者信息进行核查、登记，
及时办理
-/
def check_b498fa8ea938_32 : Rule := ⟨.time, "社区卫生服务机构、苏木乡镇卫生院、嘎查村卫生室", "及时", "对精神障碍患者信息进行核查、登记"⟩
theorem rule_b498fa8ea938_32 (e : Evidence) :
    review check_b498fa8ea938_32 e = .complete ↔ fulfilled check_b498fa8ea938_32 e :=
  complete_iff check_b498fa8ea938_32 e
example : tests check_b498fa8ea938_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第四十一条（节选）　接受投诉、举报的单位应当及时调查处理，
及时办理
-/
def check_6d56e5c5938b_41 : Rule := ⟨.time, "接受投诉、举报的单位", "及时", "调查处理"⟩
theorem rule_6d56e5c5938b_41 (e : Evidence) :
    review check_6d56e5c5938b_41 e = .complete ↔ fulfilled check_6d56e5c5938b_41 e :=
  complete_iff check_6d56e5c5938b_41 e
example : tests check_6d56e5c5938b_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第二十一条（节选）　各地区、各部门、各单位的统计机构或者统计人员应当按照自治区的规定建立统计资料档案制度，
依指定依据办理
-/
def check_1ff5b670963e_21 : Rule := ⟨.basis, "各地区、各部门、各单位的统计机构或者统计人员", "按照自治区的规定", "建立统计资料档案制度"⟩
theorem rule_1ff5b670963e_21 (e : Evidence) :
    review check_1ff5b670963e_21 e = .complete ↔ fulfilled check_1ff5b670963e_21 e :=
  complete_iff check_1ff5b670963e_21 e
example : tests check_1ff5b670963e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第十条（节选）　旗县级以上人民政府对在节水工作中做出显著成绩的单位和个人，应当按照国家和自治区有关规定给予表彰和奖励。
依指定依据办理
-/
def check_ca4ab8dafed7_10 : Rule := ⟨.basis, "旗县级以上人民政府对在节水工作中做出显著成绩的单位和个人，", "按照国家和自治区有关规定", "给予表彰和奖励"⟩
theorem rule_ca4ab8dafed7_10 (e : Evidence) :
    review check_ca4ab8dafed7_10 e = .complete ↔ fulfilled check_ca4ab8dafed7_10 e :=
  complete_iff check_ca4ab8dafed7_10 e
example : tests check_ca4ab8dafed7_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第十六条（节选）　价格主管部门应当会同有关部门根据经济社会发展水平、水资源状况、用水定额、供水成本、用水户承受能力等因素，
会同办理
-/
def check_ca4ab8dafed7_16 : Rule := ⟨.joint, "价格主管部门", "会同有关部门", "根据经济社会发展水平、水资源状况、用水定额、供水成本、用水户承受能力等因素"⟩
theorem rule_ca4ab8dafed7_16 (e : Evidence) :
    review check_ca4ab8dafed7_16 e = .complete ↔ fulfilled check_ca4ab8dafed7_16 e :=
  complete_iff check_ca4ab8dafed7_16 e
example : tests check_ca4ab8dafed7_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第二十五条（节选）　草原使用者、草原承包经营者因过度利用或者管理不善造成草原退化的，应当及时进行草原修复治理，
及时办理
-/
def check_0a9b6a3c3d84_25 : Rule := ⟨.time, "草原使用者、草原承包经营者因过度利用或者管理不善造成草原退化的，", "及时", "进行草原修复治理"⟩
theorem rule_0a9b6a3c3d84_25 (e : Evidence) :
    review check_0a9b6a3c3d84_25 e = .complete ↔ fulfilled check_0a9b6a3c3d84_25 e :=
  complete_iff check_0a9b6a3c3d84_25 e
example : tests check_0a9b6a3c3d84_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第二十条（节选）　旗县级以上人民政府司法行政部门应当定期对行政执法情况进行检查，
周期办理
-/
def check_b978bc9677f3_20 : Rule := ⟨.period, "旗县级以上人民政府司法行政部门", "定期", "对行政执法情况进行检查"⟩
theorem rule_b978bc9677f3_20 (e : Evidence) :
    review check_b978bc9677f3_20 e = .complete ↔ fulfilled check_b978bc9677f3_20 e :=
  complete_iff check_b978bc9677f3_20 e
example : tests check_b978bc9677f3_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第二十四条（节选）　苏木乡镇人民政府所在地的给据邮件，邮政企业应当及时投递到户；
及时办理
-/
def check_af706742a885_24 : Rule := ⟨.time, "苏木乡镇人民政府所在地的给据邮件，邮政企业", "及时", "投递到户"⟩
theorem rule_af706742a885_24 (e : Evidence) :
    review check_af706742a885_24 e = .complete ↔ fulfilled check_af706742a885_24 e :=
  complete_iff check_af706742a885_24 e
example : tests check_af706742a885_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第三十二条（节选）　自治区邮政管理部门应当向社会公布取得快递业务经营许可企业的名单。
社会公开
-/
def check_af706742a885_32 : Rule := ⟨.publicNotice, "自治区邮政管理部门", "向社会", "公布取得快递业务经营许可企业的名单"⟩
theorem rule_af706742a885_32 (e : Evidence) :
    review check_af706742a885_32 e = .complete ↔ fulfilled check_af706742a885_32 e :=
  complete_iff check_af706742a885_32 e
example : tests check_af706742a885_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第三十条（节选）　已经建成的建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，
依指定依据办理
-/
def check_92768b507d8b_30 : Rule := ⟨.basis, "已经建成的建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，", "按照国家有关规定", "进行抗震性能鉴定"⟩
theorem rule_92768b507d8b_30 (e : Evidence) :
    review check_92768b507d8b_30 e = .complete ↔ fulfilled check_92768b507d8b_30 e :=
  complete_iff check_92768b507d8b_30 e
example : tests check_92768b507d8b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第三十五条（节选）　机关、团体、企业事业单位应当定期排查地震可能引发的次生灾害隐患，
周期办理
-/
def check_92768b507d8b_35 : Rule := ⟨.period, "机关、团体、企业事业单位", "定期", "排查地震可能引发的次生灾害隐患"⟩
theorem rule_92768b507d8b_35 (e : Evidence) :
    review check_92768b507d8b_35 e = .complete ↔ fulfilled check_92768b507d8b_35 e :=
  complete_iff check_92768b507d8b_35 e
example : tests check_92768b507d8b_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第四十条（节选）　地震灾害发生后，抗震救灾指挥机构应当立即组织有关部门和单位迅速查清受灾情况，
立即办理
-/
def check_92768b507d8b_40 : Rule := ⟨.time, "地震灾害发生后，抗震救灾指挥机构", "立即", "组织有关部门和单位迅速查清受灾情况"⟩
theorem rule_92768b507d8b_40 (e : Evidence) :
    review check_92768b507d8b_40 e = .complete ↔ fulfilled check_92768b507d8b_40 e :=
  complete_iff check_92768b507d8b_40 e
example : tests check_92768b507d8b_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第三十六条（节选）　对濒临消失的非物质文化遗产项目，旗县级以上人民政府文化主管部门应当及时记录和收集有关资料、实物，
及时办理
-/
def check_6aff1fe5dfaf_36 : Rule := ⟨.time, "对濒临消失的非物质文化遗产项目，旗县级以上人民政府文化主管部门", "及时", "记录和收集有关资料、实物"⟩
theorem rule_6aff1fe5dfaf_36 (e : Evidence) :
    review check_6aff1fe5dfaf_36 e = .complete ↔ fulfilled check_6aff1fe5dfaf_36 e :=
  complete_iff check_6aff1fe5dfaf_36 e
example : tests check_6aff1fe5dfaf_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第三十三条（节选）　革命历史类纪念设施更改名称、加挂牌子、移址迁建，应当按照国家有关规定履行报批程序。
依指定依据办理
-/
def check_2076cf565ee9_33 : Rule := ⟨.basis, "革命历史类纪念设施更改名称、加挂牌子、移址迁建，", "按照国家有关规定", "履行报批程序"⟩
theorem rule_2076cf565ee9_33 (e : Evidence) :
    review check_2076cf565ee9_33 e = .complete ↔ fulfilled check_2076cf565ee9_33 e :=
  complete_iff check_2076cf565ee9_33 e
example : tests check_2076cf565ee9_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第三十一条（节选）　旗县级以上人民代表大会财政经济委员会或者常务委员会预算工作机构应当定期对本级及下级预算执行情况进行调查研究或者监督检查，
周期办理
-/
def check_2d1d29bf5950_31 : Rule := ⟨.period, "旗县级以上人民代表大会财政经济委员会或者常务委员会预算工作机构", "定期", "对本级及下级预算执行情况进行调查研究或者监督检查"⟩
theorem rule_2d1d29bf5950_31 (e : Evidence) :
    review check_2d1d29bf5950_31 e = .complete ↔ fulfilled check_2d1d29bf5950_31 e :=
  complete_iff check_2d1d29bf5950_31 e
example : tests check_2d1d29bf5950_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第十二条（节选）　各部门、各单位应当按照有关规定向本级财政部门报告事前绩效评估结果。
依指定依据办理
-/
def check_dab818efd14d_12 : Rule := ⟨.basis, "各部门、各单位", "按照有关规定", "向本级财政部门报告事前绩效评估结果"⟩
theorem rule_dab818efd14d_12 (e : Evidence) :
    review check_dab818efd14d_12 e = .complete ↔ fulfilled check_dab818efd14d_12 e :=
  complete_iff check_dab818efd14d_12 e
example : tests check_dab818efd14d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第三十条（节选）　旗县级以上人民政府财政部门和各部门应当及时向被评价部门、单位反馈绩效评价结果，
及时办理
-/
def check_dab818efd14d_30 : Rule := ⟨.time, "旗县级以上人民政府财政部门和各部门", "及时", "向被评价部门、单位反馈绩效评价结果"⟩
theorem rule_dab818efd14d_30 (e : Evidence) :
    review check_dab818efd14d_30 e = .complete ↔ fulfilled check_dab818efd14d_30 e :=
  complete_iff check_dab818efd14d_30 e
example : tests check_dab818efd14d_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第三十二条（节选）　饮用水水源发生水污染事故或者发生其他可能影响饮用水安全的突发性事件，饮用水供水单位应当立即采取应急措施，
立即办理
-/
def check_c8d78feeb680_32 : Rule := ⟨.time, "饮用水水源发生水污染事故或者发生其他可能影响饮用水安全的突发性事件，饮用水供水单位", "立即", "采取应急措施"⟩
theorem rule_c8d78feeb680_32 (e : Evidence) :
    review check_c8d78feeb680_32 e = .complete ↔ fulfilled check_c8d78feeb680_32 e :=
  complete_iff check_c8d78feeb680_32 e
example : tests check_c8d78feeb680_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第二十三条（节选）　因高速公路养护作业造成交通堵塞的，公安机关交通管理部门应当及时采取措施疏导交通，
及时办理
-/
def check_3e52f676acb8_23 : Rule := ⟨.time, "因高速公路养护作业造成交通堵塞的，公安机关交通管理部门", "及时", "采取措施疏导交通"⟩
theorem rule_3e52f676acb8_23 (e : Evidence) :
    review check_3e52f676acb8_23 e = .complete ↔ fulfilled check_3e52f676acb8_23 e :=
  complete_iff check_3e52f676acb8_23 e
example : tests check_3e52f676acb8_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第三十四条（节选）　造成高速公路及其附属设施损坏、污染的单位和个人应当立即报告盟行政公署、设区的市以上人民政府交通运输主管部门，
立即办理
-/
def check_3e52f676acb8_34 : Rule := ⟨.time, "造成高速公路及其附属设施损坏、污染的单位和个人", "立即", "报告盟行政公署、设区的市以上人民政府交通运输主管部门"⟩
theorem rule_3e52f676acb8_34 (e : Evidence) :
    review check_3e52f676acb8_34 e = .complete ↔ fulfilled check_3e52f676acb8_34 e :=
  complete_iff check_3e52f676acb8_34 e
example : tests check_3e52f676acb8_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第五十三条（节选）　因高速公路严重损毁、自然灾害、恶劣气象条件或者重大交通事故、道路施工作业、突发事件等严重影响行车安全的，盟行政公署、设区的市以上人民政府交通运输主管部门、高速公路经营者和公安机关交通管理部门、气象部门应当及时互相通报情况。
及时办理
-/
def check_3e52f676acb8_53 : Rule := ⟨.time, "因高速公路严重损毁、自然灾害、恶劣气象条件或者重大交通事故、道路施工作业、突发事件等严重影响行车安全的，盟行政公署、设区的市以上人民政府交通运输主管部门、高速公路经营者和公安机关交通管理部门、气象部门", "及时", "互相通报情况"⟩
theorem rule_3e52f676acb8_53 (e : Evidence) :
    review check_3e52f676acb8_53 e = .complete ↔ fulfilled check_3e52f676acb8_53 e :=
  complete_iff check_3e52f676acb8_53 e
example : tests check_3e52f676acb8_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第十三条（节选）　旗县级以上人民政府对在黑土地保护工作中做出突出贡献的单位和个人，应当按照国家和自治区有关规定给予表彰和奖励。
依指定依据办理
-/
def check_25dcaf5699e7_13 : Rule := ⟨.basis, "旗县级以上人民政府对在黑土地保护工作中做出突出贡献的单位和个人，", "按照国家和自治区有关规定", "给予表彰和奖励"⟩
theorem rule_25dcaf5699e7_13 (e : Evidence) :
    review check_25dcaf5699e7_13 e = .complete ↔ fulfilled check_25dcaf5699e7_13 e :=
  complete_iff check_25dcaf5699e7_13 e
example : tests check_25dcaf5699e7_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第二十九条（节选）　生态环境主管部门应当会同农牧、水行政部门加强黑土地灌溉用水水质的管理，
会同办理
-/
def check_25dcaf5699e7_29 : Rule := ⟨.joint, "生态环境主管部门", "会同农牧、水行政部门", "加强黑土地灌溉用水水质的管理"⟩
theorem rule_25dcaf5699e7_29 (e : Evidence) :
    review check_25dcaf5699e7_29 e = .complete ↔ fulfilled check_25dcaf5699e7_29 e :=
  complete_iff check_25dcaf5699e7_29 e
example : tests check_25dcaf5699e7_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

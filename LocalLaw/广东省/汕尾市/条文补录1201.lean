import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第二十条（节选）　港口、码头、装卸站和船舶修造拆解单位，应当按照有关规定配备足够的用于处理船舶污染物、废弃物的接收设施，
依指定依据办理
-/
def check_413127287423_20 : Rule := ⟨.basis, "港口、码头、装卸站和船舶修造拆解单位，", "按照有关规定", "配备足够的用于处理船舶污染物、废弃物的接收设施"⟩
theorem rule_413127287423_20 (e : Evidence) :
    review check_413127287423_20 e = .complete ↔ fulfilled check_413127287423_20 e :=
  complete_iff check_413127287423_20 e
example : tests check_413127287423_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第二十一条（节选）　船舶在品清湖海域因发生事故造成或者可能造成海洋环境污染损害，当事人应当立即采取有效措施控制或者消除污染，
立即办理
-/
def check_413127287423_21 : Rule := ⟨.time, "船舶在品清湖海域因发生事故造成或者可能造成海洋环境污染损害，当事人", "立即", "采取有效措施控制或者消除污染"⟩
theorem rule_413127287423_21 (e : Evidence) :
    review check_413127287423_21 e = .complete ↔ fulfilled check_413127287423_21 e :=
  complete_iff check_413127287423_21 e
example : tests check_413127287423_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第二十三条（节选）　品清湖发生突发性自然灾害和污染事件时，市、城区人民政府应当及时启动应急预案，
及时办理
-/
def check_413127287423_23 : Rule := ⟨.time, "品清湖发生突发性自然灾害和污染事件时，市、城区人民政府", "及时", "启动应急预案"⟩
theorem rule_413127287423_23 (e : Evidence) :
    review check_413127287423_23 e = .complete ↔ fulfilled check_413127287423_23 e :=
  complete_iff check_413127287423_23 e
example : tests check_413127287423_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第二十六条（节选）　生活垃圾分类管理信息应当定期向社会公布，
周期办理
-/
def check_6bcbf1f710e4_26 : Rule := ⟨.period, "生活垃圾分类管理信息", "定期", "向社会公布"⟩
theorem rule_6bcbf1f710e4_26 (e : Evidence) :
    review check_6bcbf1f710e4_26 e = .complete ↔ fulfilled check_6bcbf1f710e4_26 e :=
  complete_iff check_6bcbf1f710e4_26 e
example : tests check_6bcbf1f710e4_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第三十五条（节选）　县级三线主管部门以及镇人民政府、街道办事处应当定期对三线管理维护开展监督检查，
周期办理
-/
def check_7ff37d4643af_35 : Rule := ⟨.period, "县级三线主管部门以及镇人民政府、街道办事处", "定期", "对三线管理维护开展监督检查"⟩
theorem rule_7ff37d4643af_35 (e : Evidence) :
    review check_7ff37d4643af_35 e = .complete ↔ fulfilled check_7ff37d4643af_35 e :=
  complete_iff check_7ff37d4643af_35 e
example : tests check_7ff37d4643af_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第二十九条（节选）　道路上设置的各种井盖、沟盖出现损坏、移位或者丢失的，权属单位或者养护管理单位应当及时设立警示标志，
及时办理
-/
def check_54e14f82404f_29 : Rule := ⟨.time, "道路上设置的各种井盖、沟盖出现损坏、移位或者丢失的，权属单位或者养护管理单位", "及时", "设立警示标志"⟩
theorem rule_54e14f82404f_29 (e : Evidence) :
    review check_54e14f82404f_29 e = .complete ↔ fulfilled check_54e14f82404f_29 e :=
  complete_iff check_54e14f82404f_29 e
example : tests check_54e14f82404f_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第二十四条（节选）　大型公共建筑物、社会公共停车场、新建住宅区应当按照国家有关规定建设电动汽车充电设施或者预留安装条件，
依指定依据办理
-/
def check_a24f30ef88c4_24 : Rule := ⟨.basis, "大型公共建筑物、社会公共停车场、新建住宅区", "按照国家有关规定", "建设电动汽车充电设施或者预留安装条件"⟩
theorem rule_a24f30ef88c4_24 (e : Evidence) :
    review check_a24f30ef88c4_24 e = .complete ↔ fulfilled check_a24f30ef88c4_24 e :=
  complete_iff check_a24f30ef88c4_24 e
example : tests check_a24f30ef88c4_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第三十条（节选）　城市管理行政主管部门和有关部门应当及时共享规划、用地、施工、房屋交易与租赁、市场主体登记、经营场所相关证照核发、违法建设查处信息等管理信息，
及时办理
-/
def check_a24f30ef88c4_30 : Rule := ⟨.time, "城市管理行政主管部门和有关部门", "及时", "共享规划、用地、施工、房屋交易与租赁、市场主体登记、经营场所相关证照核发、违法建设查处信息等管理信息"⟩
theorem rule_a24f30ef88c4_30 (e : Evidence) :
    review check_a24f30ef88c4_30 e = .complete ↔ fulfilled check_a24f30ef88c4_30 e :=
  complete_iff check_a24f30ef88c4_30 e
example : tests check_a24f30ef88c4_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第十九条（节选）　医疗卫生机构在开展职业健康检查发现疑似职业病病人时，应当书面告知劳动者本人，
书面方式
-/
def check_e4d13a3da7b5_19 : Rule := ⟨.written, "医疗卫生机构在开展职业健康检查发现疑似职业病病人时，", "书面", "告知劳动者本人"⟩
theorem rule_e4d13a3da7b5_19 (e : Evidence) :
    review check_e4d13a3da7b5_19 e = .complete ↔ fulfilled check_e4d13a3da7b5_19 e :=
  complete_iff check_e4d13a3da7b5_19 e
example : tests check_e4d13a3da7b5_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第二十八条（节选）　上级医院应当及时将危重症稳定期患者、急性病或者手术后恢复期患者转诊至基层医疗卫生机构。
及时办理
-/
def check_e4d13a3da7b5_28 : Rule := ⟨.time, "上级医院", "及时", "将危重症稳定期患者、急性病或者手术后恢复期患者转诊至基层医疗卫生机构"⟩
theorem rule_e4d13a3da7b5_28 (e : Evidence) :
    review check_e4d13a3da7b5_28 e = .complete ↔ fulfilled check_e4d13a3da7b5_28 e :=
  complete_iff check_e4d13a3da7b5_28 e
example : tests check_e4d13a3da7b5_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第三十八条（节选）　约谈对象应当立即采取措施进行整改，
立即办理
-/
def check_e4d13a3da7b5_38 : Rule := ⟨.time, "约谈对象", "立即", "采取措施进行整改"⟩
theorem rule_e4d13a3da7b5_38 (e : Evidence) :
    review check_e4d13a3da7b5_38 e = .complete ↔ fulfilled check_e4d13a3da7b5_38 e :=
  complete_iff check_e4d13a3da7b5_38 e
example : tests check_e4d13a3da7b5_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第十三条（节选）　接受投诉举报的有关单位应当及时受理、依法处理，
及时办理
-/
def check_1f7a8b958c6a_13 : Rule := ⟨.time, "接受投诉举报的有关单位", "及时", "受理、依法处理"⟩
theorem rule_1f7a8b958c6a_13 (e : Evidence) :
    review check_1f7a8b958c6a_13 e = .complete ↔ fulfilled check_1f7a8b958c6a_13 e :=
  complete_iff check_1f7a8b958c6a_13 e
example : tests check_1f7a8b958c6a_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第十五条（节选）　房屋所在地公安派出所对收到的租赁房屋信息，应当及时登记、录入租赁房屋信息管理网络系统。
及时办理
-/
def check_1f7a8b958c6a_15 : Rule := ⟨.time, "房屋所在地公安派出所对收到的租赁房屋信息，", "及时", "登记、录入租赁房屋信息管理网络系统"⟩
theorem rule_1f7a8b958c6a_15 (e : Evidence) :
    review check_1f7a8b958c6a_15 e = .complete ↔ fulfilled check_1f7a8b958c6a_15 e :=
  complete_iff check_1f7a8b958c6a_15 e
example : tests check_1f7a8b958c6a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第二十六条（节选）　对发现存在严重违法行为或用水、用电、用气异常变化等重大安全隐患的情形应当及时向市、县级政府有关部门报告。
及时办理
-/
def check_1f7a8b958c6a_26 : Rule := ⟨.time, "对发现存在严重违法行为或用水、用电、用气异常变化等重大安全隐患的情形", "及时", "向市、县级政府有关部门报告"⟩
theorem rule_1f7a8b958c6a_26 (e : Evidence) :
    review check_1f7a8b958c6a_26 e = .complete ↔ fulfilled check_1f7a8b958c6a_26 e :=
  complete_iff check_1f7a8b958c6a_26 e
example : tests check_1f7a8b958c6a_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第三十三条（节选）　居住出租房屋为危险房屋，有发生安全事故现实危险的，镇人民政府、街道办事处应当立即告知出租人、承租人，
立即办理
-/
def check_1f7a8b958c6a_33 : Rule := ⟨.time, "居住出租房屋为危险房屋，有发生安全事故现实危险的，镇人民政府、街道办事处", "立即", "告知出租人、承租人"⟩
theorem rule_1f7a8b958c6a_33 (e : Evidence) :
    review check_1f7a8b958c6a_33 e = .complete ↔ fulfilled check_1f7a8b958c6a_33 e :=
  complete_iff check_1f7a8b958c6a_33 e
example : tests check_1f7a8b958c6a_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第七条（节选）　各相关部门执法过程中发现不属于本部门查处的破坏山体生态环境行为，应当及时告知相应职能部门依法处理；
及时办理
-/
def check_d1635d5953e7_7 : Rule := ⟨.time, "各相关部门执法过程中发现不属于本部门查处的破坏山体生态环境行为，", "及时", "告知相应职能部门依法处理"⟩
theorem rule_d1635d5953e7_7 (e : Evidence) :
    review check_d1635d5953e7_7 e = .complete ↔ fulfilled check_d1635d5953e7_7 e :=
  complete_iff check_d1635d5953e7_7 e
example : tests check_d1635d5953e7_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第二十六条（节选）　道路路面严重破损的，管理单位应当及时修复破损路面，
及时办理
-/
def check_6f3808e8ec6e_26 : Rule := ⟨.time, "道路路面严重破损的，管理单位", "及时", "修复破损路面"⟩
theorem rule_6f3808e8ec6e_26 (e : Evidence) :
    review check_6f3808e8ec6e_26 e = .complete ↔ fulfilled check_6f3808e8ec6e_26 e :=
  complete_iff check_6f3808e8ec6e_26 e
example : tests check_6f3808e8ec6e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第二十六条（节选）　对于生态保护敏感海域、非法海砂开采高发区域，市海洋综合执法机构应当会同有关部门开展专项执法行动，
会同办理
-/
def check_6e496d53be81_26 : Rule := ⟨.joint, "对于生态保护敏感海域、非法海砂开采高发区域，市海洋综合执法机构", "会同有关部门", "开展专项执法行动"⟩
theorem rule_6e496d53be81_26 (e : Evidence) :
    review check_6e496d53be81_26 e = .complete ↔ fulfilled check_6e496d53be81_26 e :=
  complete_iff check_6e496d53be81_26 e
example : tests check_6e496d53be81_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

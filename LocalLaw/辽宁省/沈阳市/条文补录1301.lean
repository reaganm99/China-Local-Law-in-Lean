import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第二十三条（节选）　历史建筑不得违法拆除、改建、扩建。
直接禁止行为
-/
def check_cdd50cb917f6_23 : Rule := ⟨.direct, "历史建筑", "", "违法拆除、改建、扩建"⟩
theorem rule_cdd50cb917f6_23 (e : Evidence) :
    review check_cdd50cb917f6_23 e = .conflict ↔ conflictFacts check_cdd50cb917f6_23 e :=
  conflict_iff check_cdd50cb917f6_23 e
example : tests check_cdd50cb917f6_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第十八条（节选）　不得利用假期、公休日、课余时间组织学生有偿补课或者讲新课。
直接禁止行为
-/
def check_2f77d31f0e78_18 : Rule := ⟨.direct, "", "", "利用假期、公休日、课余时间组织学生有偿补课或者讲新课"⟩
theorem rule_2f77d31f0e78_18 (e : Evidence) :
    review check_2f77d31f0e78_18 e = .conflict ↔ conflictFacts check_2f77d31f0e78_18 e :=
  conflict_iff check_2f77d31f0e78_18 e
example : tests check_2f77d31f0e78_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第二十二条（节选）　中、小学校及其规划预留用地不得改为他用。
直接禁止行为
-/
def check_2f77d31f0e78_22 : Rule := ⟨.direct, "中、小学校及其规划预留用地", "", "改为他用"⟩
theorem rule_2f77d31f0e78_22 (e : Evidence) :
    review check_2f77d31f0e78_22 e = .conflict ↔ conflictFacts check_2f77d31f0e78_22 e :=
  conflict_iff check_2f77d31f0e78_22 e
example : tests check_2f77d31f0e78_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第二十九条（节选）　不得违反法律法规有关规定在学校周边二百米内设立互联网服务营业场所、营业性歌舞娱乐场所；
直接禁止行为
-/
def check_2f77d31f0e78_29 : Rule := ⟨.direct, "", "", "违反法律法规有关规定在学校周边二百米内设立互联网服务营业场所、营业性歌舞娱乐场所"⟩
theorem rule_2f77d31f0e78_29 (e : Evidence) :
    review check_2f77d31f0e78_29 e = .conflict ↔ conflictFacts check_2f77d31f0e78_29 e :=
  conflict_iff check_2f77d31f0e78_29 e
example : tests check_2f77d31f0e78_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第三十三条（节选）　清单之外，不得违法实施行政许可。
直接禁止行为
-/
def check_1374f146715e_33 : Rule := ⟨.direct, "清单之外，", "", "违法实施行政许可"⟩
theorem rule_1374f146715e_33 (e : Evidence) :
    review check_1374f146715e_33 e = .conflict ↔ conflictFacts check_1374f146715e_33 e :=
  conflict_iff check_1374f146715e_33 e
example : tests check_1374f146715e_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第三十七条（节选）　清单之外的事项，政府有关主管部门、公用企事业单位和服务机构不得索要证明。
直接禁止行为
-/
def check_1374f146715e_37 : Rule := ⟨.direct, "清单之外的事项，政府有关主管部门、公用企事业单位和服务机构", "", "索要证明"⟩
theorem rule_1374f146715e_37 (e : Evidence) :
    review check_1374f146715e_37 e = .conflict ↔ conflictFacts check_1374f146715e_37 e :=
  conflict_iff check_1374f146715e_37 e
example : tests check_1374f146715e_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第二十七条（节选）　管理中心不得向他人提供担保。
直接禁止行为
-/
def check_6ea5e7686920_27 : Rule := ⟨.direct, "管理中心", "", "向他人提供担保"⟩
theorem rule_6ea5e7686920_27 (e : Evidence) :
    review check_6ea5e7686920_27 e = .conflict ↔ conflictFacts check_6ea5e7686920_27 e :=
  conflict_iff check_6ea5e7686920_27 e
example : tests check_6ea5e7686920_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第二十八条（节选）　政府采购不得设置不利于中小企业的歧视性条件。
直接禁止行为
-/
def check_47043b4c55d2_28 : Rule := ⟨.direct, "政府采购", "", "设置不利于中小企业的歧视性条件"⟩
theorem rule_47043b4c55d2_28 (e : Evidence) :
    review check_47043b4c55d2_28 e = .conflict ↔ conflictFacts check_47043b4c55d2_28 e :=
  conflict_iff check_47043b4c55d2_28 e
example : tests check_47043b4c55d2_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第八条（节选）　禁止任何单位和个人在公路上非法设卡、收费、罚款和拦截车辆。
直接禁止行为
-/
def check_1dd93ce1ee1b_8 : Rule := ⟨.direct, "", "", "任何单位和个人在公路上非法设卡、收费、罚款和拦截车辆"⟩
theorem rule_1dd93ce1ee1b_8 (e : Evidence) :
    review check_1dd93ce1ee1b_8 e = .conflict ↔ conflictFacts check_1dd93ce1ee1b_8 e :=
  conflict_iff check_1dd93ce1ee1b_8 e
example : tests check_1dd93ce1ee1b_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第六条（节选）　养犬不得损害他人合法权益和公共利益；
直接禁止行为
-/
def check_c11c48ceb4c5_6 : Rule := ⟨.direct, "养犬", "", "损害他人合法权益和公共利益"⟩
theorem rule_c11c48ceb4c5_6 (e : Evidence) :
    review check_c11c48ceb4c5_6 e = .conflict ↔ conflictFacts check_c11c48ceb4c5_6 e :=
  conflict_iff check_c11c48ceb4c5_6 e
example : tests check_c11c48ceb4c5_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第八条（节选）　重点管理区内的住户每户准养一只犬，不得饲养烈性犬、大型犬。
直接禁止行为
-/
def check_c11c48ceb4c5_8 : Rule := ⟨.direct, "重点管理区内的住户每户准养一只犬，", "", "饲养烈性犬、大型犬"⟩
theorem rule_c11c48ceb4c5_8 (e : Evidence) :
    review check_c11c48ceb4c5_8 e = .conflict ↔ conflictFacts check_c11c48ceb4c5_8 e :=
  conflict_iff check_c11c48ceb4c5_8 e
example : tests check_c11c48ceb4c5_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第十八条（节选）　依法设立的民间的犬救助机构，不得从事犬的经营活动。
直接禁止行为
-/
def check_c11c48ceb4c5_18 : Rule := ⟨.direct, "依法设立的民间的犬救助机构，", "", "从事犬的经营活动"⟩
theorem rule_c11c48ceb4c5_18 (e : Evidence) :
    review check_c11c48ceb4c5_18 e = .conflict ↔ conflictFacts check_c11c48ceb4c5_18 e :=
  conflict_iff check_c11c48ceb4c5_18 e
example : tests check_c11c48ceb4c5_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第十一条（节选）　设立再生资源回收站（点）不得影响城市容貌。
直接禁止行为
-/
def check_66861cdfde92_11 : Rule := ⟨.direct, "设立再生资源回收站（点）", "", "影响城市容貌"⟩
theorem rule_66861cdfde92_11 (e : Evidence) :
    review check_66861cdfde92_11 e = .conflict ↔ conflictFacts check_66861cdfde92_11 e :=
  conflict_iff check_66861cdfde92_11 e
example : tests check_66861cdfde92_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第二十一条（节选）　从事回收活动不得干扰居民正常生活。
直接禁止行为
-/
def check_66861cdfde92_21 : Rule := ⟨.direct, "从事回收活动", "", "干扰居民正常生活"⟩
theorem rule_66861cdfde92_21 (e : Evidence) :
    review check_66861cdfde92_21 e = .conflict ↔ conflictFacts check_66861cdfde92_21 e :=
  conflict_iff check_66861cdfde92_21 e
example : tests check_66861cdfde92_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第九条（节选）　在文物保护单位的建设控制地带内进行建设工程或者开矿、采石、采水等地下作业，不得危及文物本体的安全。
直接禁止行为
-/
def check_37542dca459f_9 : Rule := ⟨.direct, "在文物保护单位的建设控制地带内进行建设工程或者开矿、采石、采水等地下作业，", "", "危及文物本体的安全"⟩
theorem rule_37542dca459f_9 (e : Evidence) :
    review check_37542dca459f_9 e = .conflict ↔ conflictFacts check_37542dca459f_9 e :=
  conflict_iff check_37542dca459f_9 e
example : tests check_37542dca459f_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第六条（节选）　编制修建性详细规划，不得违反控制性详细规划确定的强制内容。
直接禁止行为
-/
def check_3b41a35a9a30_6 : Rule := ⟨.direct, "编制修建性详细规划，", "", "违反控制性详细规划确定的强制内容"⟩
theorem rule_3b41a35a9a30_6 (e : Evidence) :
    review check_3b41a35a9a30_6 e = .conflict ↔ conflictFacts check_3b41a35a9a30_6 e :=
  conflict_iff check_3b41a35a9a30_6 e
example : tests check_3b41a35a9a30_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第四十二条（节选）　禁止生产、销售不符合节水标准的用水器具。
直接禁止行为
-/
def check_f2d8f4d6441a_42 : Rule := ⟨.direct, "", "", "生产、销售不符合节水标准的用水器具"⟩
theorem rule_f2d8f4d6441a_42 (e : Evidence) :
    review check_f2d8f4d6441a_42 e = .conflict ↔ conflictFacts check_f2d8f4d6441a_42 e :=
  conflict_iff check_f2d8f4d6441a_42 e
example : tests check_f2d8f4d6441a_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第二十六条（节选）　经营者不得转让、出租和质押公共汽车客运线路经营权。
直接禁止行为
-/
def check_d2495461dbe2_26 : Rule := ⟨.direct, "经营者", "", "转让、出租和质押公共汽车客运线路经营权"⟩
theorem rule_d2495461dbe2_26 (e : Evidence) :
    review check_d2495461dbe2_26 e = .conflict ↔ conflictFacts check_d2495461dbe2_26 e :=
  conflict_iff check_d2495461dbe2_26 e
example : tests check_d2495461dbe2_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第二十七条（节选）　公共汽车客运实行公司化经营，不得采取承包、挂靠、联营、个体等方式经营。
直接禁止行为
-/
def check_d2495461dbe2_27 : Rule := ⟨.direct, "公共汽车客运实行公司化经营，", "", "采取承包、挂靠、联营、个体等方式经营"⟩
theorem rule_d2495461dbe2_27 (e : Evidence) :
    review check_d2495461dbe2_27 e = .conflict ↔ conflictFacts check_d2495461dbe2_27 e :=
  conflict_iff check_d2495461dbe2_27 e
example : tests check_d2495461dbe2_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第十八条（节选）　禁止滥倒或者堆放垃圾、粪便、污染物及其他废弃物。
直接禁止行为
-/
def check_2f130a0cf90e_18 : Rule := ⟨.direct, "", "", "滥倒或者堆放垃圾、粪便、污染物及其他废弃物"⟩
theorem rule_2f130a0cf90e_18 (e : Evidence) :
    review check_2f130a0cf90e_18 e = .conflict ↔ conflictFacts check_2f130a0cf90e_18 e :=
  conflict_iff check_2f130a0cf90e_18 e
example : tests check_2f130a0cf90e_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第三十三条（节选）　不得占用道路进行经营。
直接禁止行为
-/
def check_2f130a0cf90e_33 : Rule := ⟨.direct, "", "", "占用道路进行经营"⟩
theorem rule_2f130a0cf90e_33 (e : Evidence) :
    review check_2f130a0cf90e_33 e = .conflict ↔ conflictFacts check_2f130a0cf90e_33 e :=
  conflict_iff check_2f130a0cf90e_33 e
example : tests check_2f130a0cf90e_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第三十七条（节选）　任何单位和个人不得擅自挪移、破坏或者拆除道路停车设备、设施；
擅自行为限制
-/
def check_2429ea763ce3_37 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "挪移、破坏或者拆除道路停车设备、设施"⟩
theorem rule_2429ea763ce3_37 (e : Evidence) :
    review check_2429ea763ce3_37 e = .conflict ↔ conflictFacts check_2429ea763ce3_37 e :=
  conflict_iff check_2429ea763ce3_37 e
example : tests check_2429ea763ce3_37 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第十八条（节选）　市和区、县（市）人民政府有关主管部门、街道办事处不得擅自在城市社区设立工作机构或者挂牌。
擅自行为限制
-/
def check_d4a0d6f40023_18 : Rule := ⟨.unilateral, "市和区、县（市）人民政府有关主管部门、街道办事处", "擅自", "在城市社区设立工作机构或者挂牌"⟩
theorem rule_d4a0d6f40023_18 (e : Evidence) :
    review check_d4a0d6f40023_18 e = .conflict ↔ conflictFacts check_d4a0d6f40023_18 e :=
  conflict_iff check_d4a0d6f40023_18 e
example : tests check_d4a0d6f40023_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第二十一条（节选）　鼓励利用阳台增加绿量，但不得侵害他人合法权益或者影响建筑物、构筑物安全。
直接禁止行为
-/
def check_a1efe5e31b9a_21 : Rule := ⟨.direct, "鼓励利用阳台增加绿量，但", "", "侵害他人合法权益或者影响建筑物、构筑物安全"⟩
theorem rule_a1efe5e31b9a_21 (e : Evidence) :
    review check_a1efe5e31b9a_21 e = .conflict ↔ conflictFacts check_a1efe5e31b9a_21 e :=
  conflict_iff check_a1efe5e31b9a_21 e
example : tests check_a1efe5e31b9a_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第二十九条（节选）　在市人民政府划定的禁行、禁用区域，禁止驶入高排放车辆或者使用高排放非道路移动机械。
直接禁止行为
-/
def check_98dd6e7f29af_29 : Rule := ⟨.direct, "在市人民政府划定的禁行、禁用区域，", "", "驶入高排放车辆或者使用高排放非道路移动机械"⟩
theorem rule_98dd6e7f29af_29 (e : Evidence) :
    review check_98dd6e7f29af_29 e = .conflict ↔ conflictFacts check_98dd6e7f29af_29 e :=
  conflict_iff check_98dd6e7f29af_29 e
example : tests check_98dd6e7f29af_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第四十条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_98dd6e7f29af_40 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_98dd6e7f29af_40 (e : Evidence) :
    review check_98dd6e7f29af_40 e = .conflict ↔ conflictFacts check_98dd6e7f29af_40 e :=
  conflict_iff check_98dd6e7f29af_40 e
example : tests check_98dd6e7f29af_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第四十三条（节选）　汽车维修企业不得违法从事露天喷涂、补漆等产生挥发性有机物污染的作业。
直接禁止行为
-/
def check_98dd6e7f29af_43 : Rule := ⟨.direct, "汽车维修企业", "", "违法从事露天喷涂、补漆等产生挥发性有机物污染的作业"⟩
theorem rule_98dd6e7f29af_43 (e : Evidence) :
    review check_98dd6e7f29af_43 e = .conflict ↔ conflictFacts check_98dd6e7f29af_43 e :=
  conflict_iff check_98dd6e7f29af_43 e
example : tests check_98dd6e7f29af_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第八条（节选）　注册执业人员不得涂改、倒卖、出租、出借或者以其他形式非法转让资格证书、注册证书和执业印章。
直接禁止行为
-/
def check_8c80b917b285_8 : Rule := ⟨.direct, "注册执业人员", "", "涂改、倒卖、出租、出借或者以其他形式非法转让资格证书、注册证书和执业印章"⟩
theorem rule_8c80b917b285_8 (e : Evidence) :
    review check_8c80b917b285_8 e = .conflict ↔ conflictFacts check_8c80b917b285_8 e :=
  conflict_iff check_8c80b917b285_8 e
example : tests check_8c80b917b285_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第二十一条（节选）　志愿服务组织、志愿者不得向志愿服务对象收取或者变相收取报酬。
直接禁止行为
-/
def check_f4a13763b3db_21 : Rule := ⟨.direct, "志愿服务组织、志愿者", "", "向志愿服务对象收取或者变相收取报酬"⟩
theorem rule_f4a13763b3db_21 (e : Evidence) :
    review check_f4a13763b3db_21 e = .conflict ↔ conflictFacts check_f4a13763b3db_21 e :=
  conflict_iff check_f4a13763b3db_21 e
example : tests check_f4a13763b3db_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第二十二条（节选）　禁止毁林开垦、采石、采砂、采土以及其他毁坏林地的行为。
直接禁止行为
-/
def check_ea5a2d1917e1_22 : Rule := ⟨.direct, "", "", "毁林开垦、采石、采砂、采土以及其他毁坏林地的行为"⟩
theorem rule_ea5a2d1917e1_22 (e : Evidence) :
    review check_ea5a2d1917e1_22 e = .conflict ↔ conflictFacts check_ea5a2d1917e1_22 e :=
  conflict_iff check_ea5a2d1917e1_22 e
example : tests check_ea5a2d1917e1_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第十四条（节选）　任何部门和个人不得拒绝归档或者据为己有。
直接禁止行为
-/
def check_f70145dd7620_14 : Rule := ⟨.direct, "任何部门和个人", "", "拒绝归档或者据为己有"⟩
theorem rule_f70145dd7620_14 (e : Evidence) :
    review check_f70145dd7620_14 e = .conflict ↔ conflictFacts check_f70145dd7620_14 e :=
  conflict_iff check_f70145dd7620_14 e
example : tests check_f70145dd7620_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第十五条（节选）　档案验收不合格的项目，不得进行项目验收、鉴定。
直接禁止行为
-/
def check_f70145dd7620_15 : Rule := ⟨.direct, "档案验收不合格的项目，", "", "进行项目验收、鉴定"⟩
theorem rule_f70145dd7620_15 (e : Evidence) :
    review check_f70145dd7620_15 e = .conflict ↔ conflictFacts check_f70145dd7620_15 e :=
  conflict_iff check_f70145dd7620_15 e
example : tests check_f70145dd7620_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第二十二条（节选）　禁止任何组织和个人倒卖、涂改、伪造档案。
直接禁止行为
-/
def check_f70145dd7620_22 : Rule := ⟨.direct, "", "", "任何组织和个人倒卖、涂改、伪造档案"⟩
theorem rule_f70145dd7620_22 (e : Evidence) :
    review check_f70145dd7620_22 e = .conflict ↔ conflictFacts check_f70145dd7620_22 e :=
  conflict_iff check_f70145dd7620_22 e
example : tests check_f70145dd7620_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第三十七条（节选）　新建建筑在供热设施保修期内不得办理暂停供热。
直接禁止行为
-/
def check_8bc4ec1029c8_37 : Rule := ⟨.direct, "新建建筑在供热设施保修期内", "", "办理暂停供热"⟩
theorem rule_8bc4ec1029c8_37 (e : Evidence) :
    review check_8bc4ec1029c8_37 e = .conflict ↔ conflictFacts check_8bc4ec1029c8_37 e :=
  conflict_iff check_8bc4ec1029c8_37 e
example : tests check_8bc4ec1029c8_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第二十九条（节选）　其他组织和个人不得向社会发布灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_2fdd046dfc54_29 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_2fdd046dfc54_29 (e : Evidence) :
    review check_2fdd046dfc54_29 e = .conflict ↔ conflictFacts check_2fdd046dfc54_29 e :=
  conflict_iff check_2fdd046dfc54_29 e
example : tests check_2fdd046dfc54_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第二十条（节选）　在饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_f52b376657da_20 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_f52b376657da_20 (e : Evidence) :
    review check_f52b376657da_20 e = .conflict ↔ conflictFacts check_f52b376657da_20 e :=
  conflict_iff check_f52b376657da_20 e
example : tests check_f52b376657da_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第三十条（节选）　禁止使用地下水和自来水作为城市景观水体的补水。
直接禁止行为
-/
def check_f52b376657da_30 : Rule := ⟨.direct, "", "", "使用地下水和自来水作为城市景观水体的补水"⟩
theorem rule_f52b376657da_30 (e : Evidence) :
    review check_f52b376657da_30 e = .conflict ↔ conflictFacts check_f52b376657da_30 e :=
  conflict_iff check_f52b376657da_30 e
example : tests check_f52b376657da_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第三十八条（节选）　禁止向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物。
直接禁止行为
-/
def check_f52b376657da_38 : Rule := ⟨.direct, "", "", "向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物"⟩
theorem rule_f52b376657da_38 (e : Evidence) :
    review check_f52b376657da_38 e = .conflict ↔ conflictFacts check_f52b376657da_38 e :=
  conflict_iff check_f52b376657da_38 e
example : tests check_f52b376657da_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第三十九条（节选）　禁止向河流湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物和其他污染物。
直接禁止行为
-/
def check_f52b376657da_39 : Rule := ⟨.direct, "", "", "向河流湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物和其他污染物"⟩
theorem rule_f52b376657da_39 (e : Evidence) :
    review check_f52b376657da_39 e = .conflict ↔ conflictFacts check_f52b376657da_39 e :=
  conflict_iff check_f52b376657da_39 e
example : tests check_f52b376657da_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第四十五条（节选）　禁止建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目。
直接禁止行为
-/
def check_f52b376657da_45 : Rule := ⟨.direct, "", "", "建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目"⟩
theorem rule_f52b376657da_45 (e : Evidence) :
    review check_f52b376657da_45 e = .conflict ↔ conflictFacts check_f52b376657da_45 e :=
  conflict_iff check_f52b376657da_45 e
example : tests check_f52b376657da_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第十一条（节选）　预留的燃气设施建设用地，不得擅自改变用途。
擅自行为限制
-/
def check_0c4013472330_11 : Rule := ⟨.unilateral, "预留的燃气设施建设用地，", "擅自", "改变用途"⟩
theorem rule_0c4013472330_11 (e : Evidence) :
    review check_0c4013472330_11 e = .conflict ↔ conflictFacts check_0c4013472330_11 e :=
  conflict_iff check_0c4013472330_11 e
example : tests check_0c4013472330_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第十二条（节选）　生活垃圾处置的设施、场所依法受到保护，任何单位和个人不得擅自关闭、闲置、拆除或者改变其用途。
擅自行为限制
-/
def check_06c0477e609c_12 : Rule := ⟨.unilateral, "生活垃圾处置的设施、场所依法受到保护，任何单位和个人", "擅自", "关闭、闲置、拆除或者改变其用途"⟩
theorem rule_06c0477e609c_12 (e : Evidence) :
    review check_06c0477e609c_12 e = .conflict ↔ conflictFacts check_06c0477e609c_12 e :=
  conflict_iff check_06c0477e609c_12 e
example : tests check_06c0477e609c_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第十九条（节选）　禁止向耕地排放建筑垃圾等固体废弃物。
直接禁止行为
-/
def check_cc8bf1ee6755_19 : Rule := ⟨.direct, "", "", "向耕地排放建筑垃圾等固体废弃物"⟩
theorem rule_cc8bf1ee6755_19 (e : Evidence) :
    review check_cc8bf1ee6755_19 e = .conflict ↔ conflictFacts check_cc8bf1ee6755_19 e :=
  conflict_iff check_cc8bf1ee6755_19 e
example : tests check_cc8bf1ee6755_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第十二条（节选）　禁止将防雷工程转包或者违法分包。
直接禁止行为
-/
def check_1a042d6476bf_12 : Rule := ⟨.direct, "", "", "将防雷工程转包或者违法分包"⟩
theorem rule_1a042d6476bf_12 (e : Evidence) :
    review check_1a042d6476bf_12 e = .conflict ↔ conflictFacts check_1a042d6476bf_12 e :=
  conflict_iff check_1a042d6476bf_12 e
example : tests check_1a042d6476bf_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第八条（节选）　双方协商代表不得相互兼任。
直接禁止行为
-/
def check_eb56fef7b0da_8 : Rule := ⟨.direct, "双方协商代表", "", "相互兼任"⟩
theorem rule_eb56fef7b0da_8 (e : Evidence) :
    review check_eb56fef7b0da_8 e = .conflict ↔ conflictFacts check_eb56fef7b0da_8 e :=
  conflict_iff check_eb56fef7b0da_8 e
example : tests check_eb56fef7b0da_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第十条（节选）　专职或者兼职工会工作人员不得担任用人单位一方协商代表。
直接禁止行为
-/
def check_eb56fef7b0da_10 : Rule := ⟨.direct, "专职或者兼职工会工作人员", "", "担任用人单位一方协商代表"⟩
theorem rule_eb56fef7b0da_10 (e : Evidence) :
    review check_eb56fef7b0da_10 e = .conflict ↔ conflictFacts check_eb56fef7b0da_10 e :=
  conflict_iff check_eb56fef7b0da_10 e
example : tests check_eb56fef7b0da_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

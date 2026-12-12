import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第十七条（节选）　自贸试验区应当落实外商投资安全审查制度。
同一记录办理事项核对
-/
def check_d2f6b02d9abf_17 : Rule :=
  ⟨"自贸试验区应当", false, .actImplement, "外商投资安全审查制度"⟩
theorem rule_d2f6b02d9abf_17 (e : Evidence) :
    review check_d2f6b02d9abf_17 e = .matched ↔ backed check_d2f6b02d9abf_17 e :=
  matched_iff check_d2f6b02d9abf_17 e
example : tests check_d2f6b02d9abf_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第八条（节选）　在一级保护区边界线上应当设置标牌、界碑，
同一记录办理事项核对
-/
def check_1194d1dd4b28_8 : Rule :=
  ⟨"在一级保护区边界线上应当", false, .actSetUp, "标牌、界碑"⟩
theorem rule_1194d1dd4b28_8 (e : Evidence) :
    review check_1194d1dd4b28_8 e = .matched ↔ backed check_1194d1dd4b28_8 e :=
  matched_iff check_1194d1dd4b28_8 e
example : tests check_1194d1dd4b28_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第十七条（节选）　中小学校、幼儿园建设应当执行国家质量安全有关法律法规和工程建设标准，
同一记录办理事项核对
-/
def check_a8312104dc2c_17 : Rule :=
  ⟨"中小学校、幼儿园建设应当", false, .actExecute, "国家质量安全有关法律法规和工程建设标准"⟩
theorem rule_a8312104dc2c_17 (e : Evidence) :
    review check_a8312104dc2c_17 e = .matched ↔ backed check_a8312104dc2c_17 e :=
  matched_iff check_a8312104dc2c_17 e
example : tests check_a8312104dc2c_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第三十五条（节选）　乡镇人民代表大会应当配备工作人员，
同一记录办理事项核对
-/
def check_42ec4a660a56_35 : Rule :=
  ⟨"乡镇人民代表大会应当", false, .actEquip, "工作人员"⟩
theorem rule_42ec4a660a56_35 (e : Evidence) :
    review check_42ec4a660a56_35 e = .matched ↔ backed check_42ec4a660a56_35 e :=
  matched_iff check_42ec4a660a56_35 e
example : tests check_42ec4a660a56_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第七条（节选）　遇到不良地质、特殊性岩土、有害气体等不良环境或者其他可能引发工程质量与生产安全事故的情形，应当提出防治建议，
同一记录办理事项核对
-/
def check_402b560b7c07_7 : Rule :=
  ⟨"遇到不良地质、特殊性岩土、有害气体等不良环境或者其他可能引发工程质量与生产安全事故的情形，应当", false, .actPropose, "防治建议"⟩
theorem rule_402b560b7c07_7 (e : Evidence) :
    review check_402b560b7c07_7 e = .matched ↔ backed check_402b560b7c07_7 e :=
  matched_iff check_402b560b7c07_7 e
example : tests check_402b560b7c07_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第十一条（节选）　施工单位对隐蔽工程、返工可能造成较大损失的工程以及地质条件、结构复杂的工程重点部位，应当采取信息化手段记录施工过程并建档保存。
同一记录办理事项核对
-/
def check_402b560b7c07_11 : Rule :=
  ⟨"施工单位对隐蔽工程、返工可能造成较大损失的工程以及地质条件、结构复杂的工程重点部位，应当", false, .actTake, "信息化手段记录施工过程并建档保存"⟩
theorem rule_402b560b7c07_11 (e : Evidence) :
    review check_402b560b7c07_11 e = .matched ↔ backed check_402b560b7c07_11 e :=
  matched_iff check_402b560b7c07_11 e
example : tests check_402b560b7c07_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第十三条（节选）　用人单位招用人员，应当遵循公开、平等、竞争的原则，
同一记录办理事项核对
-/
def check_06004adb6b71_13 : Rule :=
  ⟨"用人单位招用人员，应当", false, .actFollow, "公开、平等、竞争的原则"⟩
theorem rule_06004adb6b71_13 (e : Evidence) :
    review check_06004adb6b71_13 e = .matched ↔ backed check_06004adb6b71_13 e :=
  matched_iff check_06004adb6b71_13 e
example : tests check_06004adb6b71_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第十四条（节选）　省人大常委会审议有关重大事项的议案或者报告，应当通知有关方面到会听取意见、回答询问。
同一记录办理事项核对
-/
def check_89b11d5aa2ba_14 : Rule :=
  ⟨"省人大常委会审议有关重大事项的议案或者报告，应当", false, .actNotify, "有关方面到会听取意见、回答询问"⟩
theorem rule_89b11d5aa2ba_14 (e : Evidence) :
    review check_89b11d5aa2ba_14 e = .matched ↔ backed check_89b11d5aa2ba_14 e :=
  matched_iff check_89b11d5aa2ba_14 e
example : tests check_89b11d5aa2ba_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第三十五条（节选）　对代表就候选人基本情况提出的有关问题，大会秘书处应当作出说明。
同一记录办理事项核对
-/
def check_af71b7de1f3a_35 : Rule :=
  ⟨"对代表就候选人基本情况提出的有关问题，大会秘书处应当", false, .actRender, "说明"⟩
theorem rule_af71b7de1f3a_35 (e : Evidence) :
    review check_af71b7de1f3a_35 e = .matched ↔ backed check_af71b7de1f3a_35 e :=
  matched_iff check_af71b7de1f3a_35 e
example : tests check_af71b7de1f3a_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第十八条（节选）　从事拖拉机、联合收割机驾驶培训的机构应当接受省农业机械管理部门的资格审验，
同一记录办理事项核对
-/
def check_45a90e957fdf_18 : Rule :=
  ⟨"从事拖拉机、联合收割机驾驶培训的机构应当", false, .actUndergo, "省农业机械管理部门的资格审验"⟩
theorem rule_45a90e957fdf_18 (e : Evidence) :
    review check_45a90e957fdf_18 e = .matched ↔ backed check_45a90e957fdf_18 e :=
  matched_iff check_45a90e957fdf_18 e
example : tests check_45a90e957fdf_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第三十二条（节选）　省人民政府应当安排专项资金，
同一记录办理事项核对
-/
def check_45a90e957fdf_32 : Rule :=
  ⟨"省人民政府应当", false, .actArrange, "专项资金"⟩
theorem rule_45a90e957fdf_32 (e : Evidence) :
    review check_45a90e957fdf_32 e = .matched ↔ backed check_45a90e957fdf_32 e :=
  matched_iff check_45a90e957fdf_32 e
example : tests check_45a90e957fdf_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第二十三条（节选）　申请涉及农业环境的农业新技术和新的农用化学产品鉴定，申请人应当提供农业环境影响评价资料，
同一记录办理事项核对
-/
def check_0da9261f43f9_23 : Rule :=
  ⟨"申请涉及农业环境的农业新技术和新的农用化学产品鉴定，申请人应当", false, .actSupply, "农业环境影响评价资料"⟩
theorem rule_0da9261f43f9_23 (e : Evidence) :
    review check_0da9261f43f9_23 e = .matched ↔ backed check_0da9261f43f9_23 e :=
  matched_iff check_0da9261f43f9_23 e
example : tests check_0da9261f43f9_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第二十四条（节选）　从事农村可再生能源工程设计、施工的单位，应当遵守有关技术规范进行设计和施工，
同一记录办理事项核对
-/
def check_3c4cde2b26c8_24 : Rule :=
  ⟨"从事农村可再生能源工程设计、施工的单位，应当", false, .actObserve, "有关技术规范进行设计和施工"⟩
theorem rule_3c4cde2b26c8_24 (e : Evidence) :
    review check_3c4cde2b26c8_24 e = .matched ↔ backed check_3c4cde2b26c8_24 e :=
  matched_iff check_3c4cde2b26c8_24 e
example : tests check_3c4cde2b26c8_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第二十九条（节选）　南岳衡山风景名胜区内的游客和其他人员，应当遵守风景名胜区的有关管理规定，
同一记录办理事项核对
-/
def check_2190882a59d1_29 : Rule :=
  ⟨"南岳衡山风景名胜区内的游客和其他人员，应当", false, .actObserve, "风景名胜区的有关管理规定"⟩
theorem rule_2190882a59d1_29 (e : Evidence) :
    review check_2190882a59d1_29 e = .matched ↔ backed check_2190882a59d1_29 e :=
  matched_iff check_2190882a59d1_29 e
example : tests check_2190882a59d1_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第六十四条（节选）　县级以上人民代表大会常务委员会对监督中发现的涉及违纪违法的问题线索，应当移交有关单位处理。
同一记录办理事项核对
-/
def check_937e2cef25da_64 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对监督中发现的涉及违纪违法的问题线索，应当", false, .actTransfer, "有关单位处理"⟩
theorem rule_937e2cef25da_64 (e : Evidence) :
    review check_937e2cef25da_64 e = .matched ↔ backed check_937e2cef25da_64 e :=
  matched_iff check_937e2cef25da_64 e
example : tests check_937e2cef25da_64 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第十七条（节选）　麻将馆、棋牌室等场所的经营管理者应当采取安装隔声门窗等有效措施防止噪声污染，
同一记录办理事项核对
-/
def check_6363cb16537e_17 : Rule :=
  ⟨"麻将馆、棋牌室等场所的经营管理者应当", false, .actTake, "安装隔声门窗等有效措施防止噪声污染"⟩
theorem rule_6363cb16537e_17 (e : Evidence) :
    review check_6363cb16537e_17 e = .matched ↔ backed check_6363cb16537e_17 e :=
  matched_iff check_6363cb16537e_17 e
example : tests check_6363cb16537e_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第三十三条（节选）　开采地下水导致地下水位过度下降、地面沉降或塌陷等地质环境问题的，开采人应当采取关闭井量、调整开采布局、人工回灌等措施进行恢复治理。
同一记录办理事项核对
-/
def check_d18d4c4b1a83_33 : Rule :=
  ⟨"开采地下水导致地下水位过度下降、地面沉降或塌陷等地质环境问题的，开采人应当", false, .actTake, "关闭井量、调整开采布局、人工回灌等措施进行恢复治理"⟩
theorem rule_d18d4c4b1a83_33 (e : Evidence) :
    review check_d18d4c4b1a83_33 e = .matched ↔ backed check_d18d4c4b1a83_33 e :=
  matched_iff check_d18d4c4b1a83_33 e
example : tests check_d18d4c4b1a83_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第三十八条（节选）　大中型水库消落区由项目法人统一管理，在不影响大中型水库安全、防洪、发电和生态环境保护的前提下，可以安排给当地移民作季节性生产使用，
同一记录可选事项核对
-/
def check_154248f7cd84_38 : Rule :=
  ⟨"大中型水库消落区由项目法人统一管理，在不影响大中型水库安全、防洪、发电和生态环境保护的前提下，可以", true, .actArrange, "给当地移民作季节性生产使用"⟩
theorem rule_154248f7cd84_38 (e : Evidence) :
    review check_154248f7cd84_38 e = .matched ↔ backed check_154248f7cd84_38 e :=
  matched_iff check_154248f7cd84_38 e
example : tests check_154248f7cd84_38 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第三十一条（节选）　生产经营单位发包或者出租生产经营项目、场所的，应当告知项目、场所的基本情况和安全生产要求，
同一记录办理事项核对
-/
def check_a33ab50857a3_31 : Rule :=
  ⟨"生产经营单位发包或者出租生产经营项目、场所的，应当", false, .actInform, "项目、场所的基本情况和安全生产要求"⟩
theorem rule_a33ab50857a3_31 (e : Evidence) :
    review check_a33ab50857a3_31 e = .matched ↔ backed check_a33ab50857a3_31 e :=
  matched_iff check_a33ab50857a3_31 e
example : tests check_a33ab50857a3_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第十一条（节选）　学生应当遵守学生行为规范，
同一记录办理事项核对
-/
def check_86fa7b368847_11 : Rule :=
  ⟨"学生应当", false, .actObserve, "学生行为规范"⟩
theorem rule_86fa7b368847_11 (e : Evidence) :
    review check_86fa7b368847_11 e = .matched ↔ backed check_86fa7b368847_11 e :=
  matched_iff check_86fa7b368847_11 e
example : tests check_86fa7b368847_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第十六条（节选）　普通学校应当接收具有接受普通教育能力的残疾适龄儿童、少年随班就读。
同一记录办理事项核对
-/
def check_86fa7b368847_16 : Rule :=
  ⟨"普通学校应当", false, .actReceive, "具有接受普通教育能力的残疾适龄儿童、少年随班就读"⟩
theorem rule_86fa7b368847_16 (e : Evidence) :
    review check_86fa7b368847_16 e = .matched ↔ backed check_86fa7b368847_16 e :=
  matched_iff check_86fa7b368847_16 e
example : tests check_86fa7b368847_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第三条（节选）　农业技术推广应当遵循《中华人民共和国农业技术推广法》规定的原则，
同一记录办理事项核对
-/
def check_0850954ee4bd_3 : Rule :=
  ⟨"农业技术推广应当", false, .actFollow, "《中华人民共和国农业技术推广法》规定的原则"⟩
theorem rule_0850954ee4bd_3 (e : Evidence) :
    review check_0850954ee4bd_3 e = .matched ↔ backed check_0850954ee4bd_3 e :=
  matched_iff check_0850954ee4bd_3 e
example : tests check_0850954ee4bd_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第八条（节选）　县级以上人民政府农业技术推广行政部门和乡镇人民政府应当完善农业技术推广机构，
同一记录办理事项核对
-/
def check_0850954ee4bd_8 : Rule :=
  ⟨"县级以上人民政府农业技术推广行政部门和乡镇人民政府应当", false, .actImprove, "农业技术推广机构"⟩
theorem rule_0850954ee4bd_8 (e : Evidence) :
    review check_0850954ee4bd_8 e = .matched ↔ backed check_0850954ee4bd_8 e :=
  matched_iff check_0850954ee4bd_8 e
example : tests check_0850954ee4bd_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第十九条（节选）　工会应当参加事故的调查处理，
同一记录办理事项核对
-/
def check_5b42be4ab311_19 : Rule :=
  ⟨"工会应当", false, .actAttend, "事故的调查处理"⟩
theorem rule_5b42be4ab311_19 (e : Evidence) :
    review check_5b42be4ab311_19 e = .matched ↔ backed check_5b42be4ab311_19 e :=
  matched_iff check_5b42be4ab311_19 e
example : tests check_5b42be4ab311_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第一条（节选）　未成年人应当遵守法律、法规和社会公德，
同一记录办理事项核对
-/
def check_b35fcc6b4aaa_1 : Rule :=
  ⟨"未成年人应当", false, .actObserve, "法律、法规和社会公德"⟩
theorem rule_b35fcc6b4aaa_1 (e : Evidence) :
    review check_b35fcc6b4aaa_1 e = .matched ↔ backed check_b35fcc6b4aaa_1 e :=
  matched_iff check_b35fcc6b4aaa_1 e
example : tests check_b35fcc6b4aaa_1 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第三条（节选）　县级以上人民政府有关部门所属气象台站，应当接受同级气象主管机构对其气象工作的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_33a8cb61dc35_3 : Rule :=
  ⟨"县级以上人民政府有关部门所属气象台站，应当", false, .actUndergo, "同级气象主管机构对其气象工作的指导、监督和行业管理"⟩
theorem rule_33a8cb61dc35_3 (e : Evidence) :
    review check_33a8cb61dc35_3 e = .matched ↔ backed check_33a8cb61dc35_3 e :=
  matched_iff check_33a8cb61dc35_3 e
example : tests check_33a8cb61dc35_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第十三条（节选）　各级广播、电视台站和省人民政府指定的报纸，应当安排专门的时间和版面，
同一记录办理事项核对
-/
def check_33a8cb61dc35_13 : Rule :=
  ⟨"各级广播、电视台站和省人民政府指定的报纸，应当", false, .actArrange, "专门的时间和版面"⟩
theorem rule_33a8cb61dc35_13 (e : Evidence) :
    review check_33a8cb61dc35_13 e = .matched ↔ backed check_33a8cb61dc35_13 e :=
  matched_iff check_33a8cb61dc35_13 e
example : tests check_33a8cb61dc35_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第十九条（节选）　生产、销售被列入国家和省规定强制回收目录的产品和包装物的企业，应当设置回收站点，
同一记录办理事项核对
-/
def check_60933b87521f_19 : Rule :=
  ⟨"生产、销售被列入国家和省规定强制回收目录的产品和包装物的企业，应当", false, .actSetUp, "回收站点"⟩
theorem rule_60933b87521f_19 (e : Evidence) :
    review check_60933b87521f_19 e = .matched ↔ backed check_60933b87521f_19 e :=
  matched_iff check_60933b87521f_19 e
example : tests check_60933b87521f_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第六条（节选）　赡养人应当履行对老年人经济上供养、生活上照料和精神上慰藉的义务。
同一记录办理事项核对
-/
def check_7771e2965c12_6 : Rule :=
  ⟨"赡养人应当", false, .actFulfill, "对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_7771e2965c12_6 (e : Evidence) :
    review check_7771e2965c12_6 e = .matched ↔ backed check_7771e2965c12_6 e :=
  matched_iff check_7771e2965c12_6 e
example : tests check_7771e2965c12_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第三十条（节选）　提供公共服务、公共产品的政府部门、企业事业单位和其他组织，应当设置老年人优先窗口，
同一记录办理事项核对
-/
def check_7771e2965c12_30 : Rule :=
  ⟨"提供公共服务、公共产品的政府部门、企业事业单位和其他组织，应当", false, .actSetUp, "老年人优先窗口"⟩
theorem rule_7771e2965c12_30 (e : Evidence) :
    review check_7771e2965c12_30 e = .matched ↔ backed check_7771e2965c12_30 e :=
  matched_iff check_7771e2965c12_30 e
example : tests check_7771e2965c12_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第十六条（节选）　与建设项目直接有关的建设、设计、施工、采购、供货、监理等单位的财务收支，应当接受审计机关的审计监督。
同一记录办理事项核对
-/
def check_eea4adf1c38c_16 : Rule :=
  ⟨"与建设项目直接有关的建设、设计、施工、采购、供货、监理等单位的财务收支，应当", false, .actUndergo, "审计机关的审计监督"⟩
theorem rule_eea4adf1c38c_16 (e : Evidence) :
    review check_eea4adf1c38c_16 e = .matched ↔ backed check_eea4adf1c38c_16 e :=
  matched_iff check_eea4adf1c38c_16 e
example : tests check_eea4adf1c38c_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二十六条（节选）　被审计单位应当接受审计机关依法实施的审计监督检查，
同一记录办理事项核对
-/
def check_eea4adf1c38c_26 : Rule :=
  ⟨"被审计单位应当", false, .actUndergo, "审计机关依法实施的审计监督检查"⟩
theorem rule_eea4adf1c38c_26 (e : Evidence) :
    review check_eea4adf1c38c_26 e = .matched ↔ backed check_eea4adf1c38c_26 e :=
  matched_iff check_eea4adf1c38c_26 e
example : tests check_eea4adf1c38c_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第二十七条（节选）　被监理工程的勘察、设计以及施工单位应当接受监理单位的监督管理，
同一记录办理事项核对
-/
def check_abcd02e455d4_27 : Rule :=
  ⟨"被监理工程的勘察、设计以及施工单位应当", false, .actUndergo, "监理单位的监督管理"⟩
theorem rule_abcd02e455d4_27 (e : Evidence) :
    review check_abcd02e455d4_27 e = .matched ↔ backed check_abcd02e455d4_27 e :=
  matched_iff check_abcd02e455d4_27 e
example : tests check_abcd02e455d4_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第四条（节选）　建设、勘察、设计、施工图审查、工程监理、检验检测、施工等相关单位，应当落实责任制度，
同一记录办理事项核对
-/
def check_c7d028f60503_4 : Rule :=
  ⟨"建设、勘察、设计、施工图审查、工程监理、检验检测、施工等相关单位，应当", false, .actImplement, "责任制度"⟩
theorem rule_c7d028f60503_4 (e : Evidence) :
    review check_c7d028f60503_4 e = .matched ↔ backed check_c7d028f60503_4 e :=
  matched_iff check_c7d028f60503_4 e
example : tests check_c7d028f60503_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第二十条（节选）　施工单位从事建筑施工活动，必须遵守有关法律法规的规定，
同一记录办理事项核对
-/
def check_c7d028f60503_20 : Rule :=
  ⟨"施工单位从事建筑施工活动，必须", false, .actObserve, "有关法律法规的规定"⟩
theorem rule_c7d028f60503_20 (e : Evidence) :
    review check_c7d028f60503_20 e = .matched ↔ backed check_c7d028f60503_20 e :=
  matched_iff check_c7d028f60503_20 e
example : tests check_c7d028f60503_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第七条（节选）　价格主管部门制定政府指导价、政府定价，应当开展成本调查，
同一记录办理事项核对
-/
def check_5b96e9738f0e_7 : Rule :=
  ⟨"价格主管部门制定政府指导价、政府定价，应当", false, .actCarryOut, "成本调查"⟩
theorem rule_5b96e9738f0e_7 (e : Evidence) :
    review check_5b96e9738f0e_7 e = .matched ↔ backed check_5b96e9738f0e_7 e :=
  matched_iff check_5b96e9738f0e_7 e
example : tests check_5b96e9738f0e_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第十一条（节选）　举行听证会，价格主管部门应当提供有关详细资料，
同一记录办理事项核对
-/
def check_5b96e9738f0e_11 : Rule :=
  ⟨"举行听证会，价格主管部门应当", false, .actSupply, "有关详细资料"⟩
theorem rule_5b96e9738f0e_11 (e : Evidence) :
    review check_5b96e9738f0e_11 e = .matched ↔ backed check_5b96e9738f0e_11 e :=
  matched_iff check_5b96e9738f0e_11 e
example : tests check_5b96e9738f0e_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第十九条（节选）　县级以上人民政府林业行政主管部门在林产品质量安全监督检查中，可以实施现场检查，
同一记录可选事项核对
-/
def check_476285bee129_19 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门在林产品质量安全监督检查中，可以", true, .actApply, "现场检查"⟩
theorem rule_476285bee129_19 (e : Evidence) :
    review check_476285bee129_19 e = .matched ↔ backed check_476285bee129_19 e :=
  matched_iff check_476285bee129_19 e
example : tests check_476285bee129_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第十九条（节选）　对无民事行为能力人和限制民事行为能力人负有监护责任的单位和个人，应当履行监护职责，
同一记录办理事项核对
-/
def check_fed5621a1f4d_19 : Rule :=
  ⟨"对无民事行为能力人和限制民事行为能力人负有监护责任的单位和个人，应当", false, .actFulfill, "监护职责"⟩
theorem rule_fed5621a1f4d_19 (e : Evidence) :
    review check_fed5621a1f4d_19 e = .matched ↔ backed check_fed5621a1f4d_19 e :=
  matched_iff check_fed5621a1f4d_19 e
example : tests check_fed5621a1f4d_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第三十一条（节选）　县级人民政府水行政主管部门应当落实运砂船舶签单发航制度，
同一记录办理事项核对
-/
def check_21f949f58c39_31 : Rule :=
  ⟨"县级人民政府水行政主管部门应当", false, .actImplement, "运砂船舶签单发航制度"⟩
theorem rule_21f949f58c39_31 (e : Evidence) :
    review check_21f949f58c39_31 e = .matched ↔ backed check_21f949f58c39_31 e :=
  matched_iff check_21f949f58c39_31 e
example : tests check_21f949f58c39_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第五条（节选）　矛盾纠纷预防化解责任主体应当建立健全矛盾纠纷多元预防化解机制，
同一记录办理事项核对
-/
def check_5972eb4140d5_5 : Rule :=
  ⟨"矛盾纠纷预防化解责任主体应当", false, .actBuildAndImprove, "矛盾纠纷多元预防化解机制"⟩
theorem rule_5972eb4140d5_5 (e : Evidence) :
    review check_5972eb4140d5_5 e = .matched ↔ backed check_5972eb4140d5_5 e :=
  matched_iff check_5972eb4140d5_5 e
example : tests check_5972eb4140d5_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第二十七条（节选）　积极引导当事人就矛盾纠纷自行协商和解，也可以邀请调解员、国家机关工作人员、村（居）民委员会等当事人认可的第三方参与协商，
同一记录可选事项核对
-/
def check_5972eb4140d5_27 : Rule :=
  ⟨"积极引导当事人就矛盾纠纷自行协商和解，也可以", true, .actInvite, "调解员、国家机关工作人员、村（居）民委员会等当事人认可的第三方参与协商"⟩
theorem rule_5972eb4140d5_27 (e : Evidence) :
    review check_5972eb4140d5_27 e = .matched ↔ backed check_5972eb4140d5_27 e :=
  matched_iff check_5972eb4140d5_27 e
example : tests check_5972eb4140d5_27 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第十六条（节选）　社会保险合作银行应当遵守合作协议，
同一记录办理事项核对
-/
def check_6201debd981a_16 : Rule :=
  ⟨"社会保险合作银行应当", false, .actObserve, "合作协议"⟩
theorem rule_6201debd981a_16 (e : Evidence) :
    review check_6201debd981a_16 e = .matched ↔ backed check_6201debd981a_16 e :=
  matched_iff check_6201debd981a_16 e
example : tests check_6201debd981a_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省社区居家养老助餐服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018519366cda145a
原文节选
第三条（节选）　新建住宅小区按规定配套建设的养老服务设施应当提供养老助餐服务场所。
同一记录办理事项核对
-/
def check_444a93d7f56a_3 : Rule :=
  ⟨"新建住宅小区按规定配套建设的养老服务设施应当", false, .actSupply, "养老助餐服务场所"⟩
theorem rule_444a93d7f56a_3 (e : Evidence) :
    review check_444a93d7f56a_3 e = .matched ↔ backed check_444a93d7f56a_3 e :=
  matched_iff check_444a93d7f56a_3 e
example : tests check_444a93d7f56a_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第七条（节选）　科协应当采取多种形式向社会宣传科学技术知识，
同一记录办理事项核对
-/
def check_fd3023166bb4_7 : Rule :=
  ⟨"科协应当", false, .actTake, "多种形式向社会宣传科学技术知识"⟩
theorem rule_fd3023166bb4_7 (e : Evidence) :
    review check_fd3023166bb4_7 e = .matched ↔ backed check_fd3023166bb4_7 e :=
  matched_iff check_fd3023166bb4_7 e
example : tests check_fd3023166bb4_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第十一条（节选）　科协可以接受人民政府及其有关部门和单位的委托，
同一记录可选事项核对
-/
def check_fd3023166bb4_11 : Rule :=
  ⟨"科协可以", true, .actUndergo, "人民政府及其有关部门和单位的委托"⟩
theorem rule_fd3023166bb4_11 (e : Evidence) :
    review check_fd3023166bb4_11 e = .matched ↔ backed check_fd3023166bb4_11 e :=
  matched_iff check_fd3023166bb4_11 e
example : tests check_fd3023166bb4_11 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第三条（节选）　公民应当接受科普教育、参加科普活动。
同一记录办理事项核对
-/
def check_b78ca03ad620_3 : Rule :=
  ⟨"公民应当", false, .actUndergo, "科普教育、参加科普活动"⟩
theorem rule_b78ca03ad620_3 (e : Evidence) :
    review check_b78ca03ad620_3 e = .matched ↔ backed check_b78ca03ad620_3 e :=
  matched_iff check_b78ca03ad620_3 e
example : tests check_b78ca03ad620_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第二十四条（节选）　网络运营者应用算法推荐技术提供互联网信息服务，应当落实算法安全主体责任，
同一记录办理事项核对
-/
def check_b68416f482f4_24 : Rule :=
  ⟨"网络运营者应用算法推荐技术提供互联网信息服务，应当", false, .actImplement, "算法安全主体责任"⟩
theorem rule_b68416f482f4_24 (e : Evidence) :
    review check_b68416f482f4_24 e = .matched ↔ backed check_b68416f482f4_24 e :=
  matched_iff check_b68416f482f4_24 e
example : tests check_b68416f482f4_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第三十条（节选）　互联网公众账号信息服务平台应当履行信息内容和公众账号管理主体责任，
同一记录办理事项核对
-/
def check_b68416f482f4_30 : Rule :=
  ⟨"互联网公众账号信息服务平台应当", false, .actFulfill, "信息内容和公众账号管理主体责任"⟩
theorem rule_b68416f482f4_30 (e : Evidence) :
    review check_b68416f482f4_30 e = .matched ↔ backed check_b68416f482f4_30 e :=
  matched_iff check_b68416f482f4_30 e
example : tests check_b68416f482f4_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第二十一条（节选）　新设立且应当建立职工代表大会制度的企业、事业单位，
同一记录办理事项核对
-/
def check_ea90f1dccf19_21 : Rule :=
  ⟨"新设立且应当", false, .actBuild, "职工代表大会制度的企业、事业单位"⟩
theorem rule_ea90f1dccf19_21 (e : Evidence) :
    review check_ea90f1dccf19_21 e = .matched ↔ backed check_ea90f1dccf19_21 e :=
  matched_iff check_ea90f1dccf19_21 e
example : tests check_ea90f1dccf19_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第九条（节选）　行政执法监督机构对关系经济社会发展大局、人民群众切身利益的重点执法领域以及罚没收入异常增长、大量异地执法、大额顶格处罚等社会反映强烈的重点执法问题，或者根据人大代表建议、政协委员提案、监察建议、司法建议、检察建议等，可以开展行政执法专项监督；
同一记录可选事项核对
-/
def check_2212b37bff8f_9 : Rule :=
  ⟨"行政执法监督机构对关系经济社会发展大局、人民群众切身利益的重点执法领域以及罚没收入异常增长、大量异地执法、大额顶格处罚等社会反映强烈的重点执法问题，或者根据人大代表建议、政协委员提案、监察建议、司法建议、检察建议等，可以", true, .actCarryOut, "行政执法专项监督"⟩
theorem rule_2212b37bff8f_9 (e : Evidence) :
    review check_2212b37bff8f_9 e = .matched ↔ backed check_2212b37bff8f_9 e :=
  matched_iff check_2212b37bff8f_9 e
example : tests check_2212b37bff8f_9 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第二十二条（节选）　有关工作机构、办事机构可以提出撤销该规范性文件的建议，
同一记录可选事项核对
-/
def check_2c926628545b_22 : Rule :=
  ⟨"有关工作机构、办事机构可以", true, .actPropose, "撤销该规范性文件的建议"⟩
theorem rule_2c926628545b_22 (e : Evidence) :
    review check_2c926628545b_22 e = .matched ↔ backed check_2c926628545b_22 e :=
  matched_iff check_2c926628545b_22 e
example : tests check_2c926628545b_22 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第三十条（节选）　快递企业经营快递业务，应当遵守国家有关禁止、限制寄递物品的规定，
同一记录办理事项核对
-/
def check_02f218506635_30 : Rule :=
  ⟨"快递企业经营快递业务，应当", false, .actObserve, "国家有关禁止、限制寄递物品的规定"⟩
theorem rule_02f218506635_30 (e : Evidence) :
    review check_02f218506635_30 e = .matched ↔ backed check_02f218506635_30 e :=
  matched_iff check_02f218506635_30 e
example : tests check_02f218506635_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湖南省重污染天气防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391f58935b58
原文节选
第六条（节选）　未达到大气环境质量标准或者未完成大气环境质量改善目标的县级以上人民政府，应当采取严格的大气污染控制措施，
同一记录办理事项核对
-/
def check_e31c24a35baf_6 : Rule :=
  ⟨"未达到大气环境质量标准或者未完成大气环境质量改善目标的县级以上人民政府，应当", false, .actTake, "严格的大气污染控制措施"⟩
theorem rule_e31c24a35baf_6 (e : Evidence) :
    review check_e31c24a35baf_6 e = .matched ↔ backed check_e31c24a35baf_6 e :=
  matched_iff check_e31c24a35baf_6 e
example : tests check_e31c24a35baf_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

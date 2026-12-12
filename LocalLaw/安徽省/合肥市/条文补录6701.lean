import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第十七条（节选）　在学校内施工作业、参观访问或者开展其他活动的单位和个人，应当遵守学校安全制度，
同一记录办理事项核对
-/
def check_44043b58d5e1_17 : Rule :=
  ⟨"在学校内施工作业、参观访问或者开展其他活动的单位和个人，应当", false, .actObserve, "学校安全制度"⟩
theorem rule_44043b58d5e1_17 (e : Evidence) :
    review check_44043b58d5e1_17 e = .matched ↔ backed check_44043b58d5e1_17 e :=
  matched_iff check_44043b58d5e1_17 e
example : tests check_44043b58d5e1_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第七条（节选）　市、县（市）区人民政府及其有关部门，编制经济社会发展规划，制定经济政策、制定或者提请制定涉及投资者或者企业重大权益的地方性法规、规章以及其他规范性文件，应当听取投资者和企业的意见和建议。
同一记录办理事项核对
-/
def check_ff2f8f34ec24_7 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门，编制经济社会发展规划，制定经济政策、制定或者提请制定涉及投资者或者企业重大权益的地方性法规、规章以及其他规范性文件，应当", false, .actHear, "投资者和企业的意见和建议"⟩
theorem rule_ff2f8f34ec24_7 (e : Evidence) :
    review check_ff2f8f34ec24_7 e = .matched ↔ backed check_ff2f8f34ec24_7 e :=
  matched_iff check_ff2f8f34ec24_7 e
example : tests check_ff2f8f34ec24_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三十一条（节选）　市、县（市）区人民政府及其有关部门应当采取多种形式及时听取民营经济组织意见，
同一记录办理事项核对
-/
def check_a9054735f30c_31 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门应当", false, .actTake, "多种形式及时听取民营经济组织意见"⟩
theorem rule_a9054735f30c_31 (e : Evidence) :
    review check_a9054735f30c_31 e = .matched ↔ backed check_a9054735f30c_31 e :=
  matched_iff check_a9054735f30c_31 e
example : tests check_a9054735f30c_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第四条（节选）　全民健身场地设施建设和管理工作应当遵循政府引导、多方参与，
同一记录办理事项核对
-/
def check_f42f52b7c44c_4 : Rule :=
  ⟨"全民健身场地设施建设和管理工作应当", false, .actFollow, "政府引导、多方参与"⟩
theorem rule_f42f52b7c44c_4 (e : Evidence) :
    review check_f42f52b7c44c_4 e = .matched ↔ backed check_f42f52b7c44c_4 e :=
  matched_iff check_f42f52b7c44c_4 e
example : tests check_f42f52b7c44c_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第十九条（节选）　新增体育设施安装竣工验收合格后应当签订协议移交公园管理机构统一管理。
同一记录办理事项核对
-/
def check_d615cb1ded8d_19 : Rule :=
  ⟨"新增体育设施安装竣工验收合格后应当", false, .actSign, "协议移交公园管理机构统一管理"⟩
theorem rule_d615cb1ded8d_19 (e : Evidence) :
    review check_d615cb1ded8d_19 e = .matched ↔ backed check_d615cb1ded8d_19 e :=
  matched_iff check_d615cb1ded8d_19 e
example : tests check_d615cb1ded8d_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第二十八条（节选）　公园内举办大型活动或者设置游乐项目应当开展安全风险评估，
同一记录办理事项核对
-/
def check_d615cb1ded8d_28 : Rule :=
  ⟨"公园内举办大型活动或者设置游乐项目应当", false, .actCarryOut, "安全风险评估"⟩
theorem rule_d615cb1ded8d_28 (e : Evidence) :
    review check_d615cb1ded8d_28 e = .matched ↔ backed check_d615cb1ded8d_28 e :=
  matched_iff check_d615cb1ded8d_28 e
example : tests check_d615cb1ded8d_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第九条（节选）　市、县（市）区古树名木保护主管部门应当设立古树名木、古树后备资源、古树群保护标志，
同一记录办理事项核对
-/
def check_982f50e8f9d3_9 : Rule :=
  ⟨"市、县（市）区古树名木保护主管部门应当", false, .actCreate, "古树名木、古树后备资源、古树群保护标志"⟩
theorem rule_982f50e8f9d3_9 (e : Evidence) :
    review check_982f50e8f9d3_9 e = .matched ↔ backed check_982f50e8f9d3_9 e :=
  matched_iff check_982f50e8f9d3_9 e
example : tests check_982f50e8f9d3_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第三条（节选）　地下综合管廊的规划、建设、运营及其监督管理工作应当遵循政府主导、社会参与，
同一记录办理事项核对
-/
def check_b6de4ce093af_3 : Rule :=
  ⟨"地下综合管廊的规划、建设、运营及其监督管理工作应当", false, .actFollow, "政府主导、社会参与"⟩
theorem rule_b6de4ce093af_3 (e : Evidence) :
    review check_b6de4ce093af_3 e = .matched ↔ backed check_b6de4ce093af_3 e :=
  matched_iff check_b6de4ce093af_3 e
example : tests check_b6de4ce093af_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第十一条（节选）　地下综合管廊的建设、勘察、设计、施工、监理单位应当履行质量安全主体责任。
同一记录办理事项核对
-/
def check_b6de4ce093af_11 : Rule :=
  ⟨"地下综合管廊的建设、勘察、设计、施工、监理单位应当", false, .actFulfill, "质量安全主体责任"⟩
theorem rule_b6de4ce093af_11 (e : Evidence) :
    review check_b6de4ce093af_11 e = .matched ↔ backed check_b6de4ce093af_11 e :=
  matched_iff check_b6de4ce093af_11 e
example : tests check_b6de4ce093af_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第四十条（节选）　分期领取建设工程规划许可证的，城乡规划主管部门应当明确各类配套设施的建设时序，
同一记录办理事项核对
-/
def check_17f0adbb0342_40 : Rule :=
  ⟨"分期领取建设工程规划许可证的，城乡规划主管部门应当", false, .actSpecify, "各类配套设施的建设时序"⟩
theorem rule_17f0adbb0342_40 (e : Evidence) :
    review check_17f0adbb0342_40 e = .matched ↔ backed check_17f0adbb0342_40 e :=
  matched_iff check_17f0adbb0342_40 e
example : tests check_17f0adbb0342_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第四十五条（节选）　在城市公共供水管道及其附属设施的安全保护范围内，城市供水单位应当设置明显标志、采取防护措施。
同一记录办理事项核对
-/
def check_26073ceee461_45 : Rule :=
  ⟨"在城市公共供水管道及其附属设施的安全保护范围内，城市供水单位应当", false, .actSetUp, "明显标志、采取防护措施"⟩
theorem rule_26073ceee461_45 (e : Evidence) :
    review check_26073ceee461_45 e = .matched ↔ backed check_26073ceee461_45 e :=
  matched_iff check_26073ceee461_45 e
example : tests check_26073ceee461_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第三十三条（节选）　利用存量土地、房产资源发展国家支持的产业、行业，可以实施一定年期内不改变用地主体和规划条件的过渡期政策。
同一记录可选事项核对
-/
def check_efbf6f3cbffc_33 : Rule :=
  ⟨"利用存量土地、房产资源发展国家支持的产业、行业，可以", true, .actApply, "一定年期内不改变用地主体和规划条件的过渡期政策"⟩
theorem rule_efbf6f3cbffc_33 (e : Evidence) :
    review check_efbf6f3cbffc_33 e = .matched ↔ backed check_efbf6f3cbffc_33 e :=
  matched_iff check_efbf6f3cbffc_33 e
example : tests check_efbf6f3cbffc_33 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第三十三条（节选）　各类商品交易市场应当遵守商务行政主管部门制定的规范，
同一记录办理事项核对
-/
def check_c30e87c6a164_33 : Rule :=
  ⟨"各类商品交易市场应当", false, .actObserve, "商务行政主管部门制定的规范"⟩
theorem rule_c30e87c6a164_33 (e : Evidence) :
    review check_c30e87c6a164_33 e = .matched ↔ backed check_c30e87c6a164_33 e :=
  matched_iff check_c30e87c6a164_33 e
example : tests check_c30e87c6a164_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第四十四条（节选）　相邻区域的流动性违法行为，可以实施共同管理，
同一记录可选事项核对
-/
def check_c30e87c6a164_44 : Rule :=
  ⟨"相邻区域的流动性违法行为，可以", true, .actApply, "共同管理"⟩
theorem rule_c30e87c6a164_44 (e : Evidence) :
    review check_c30e87c6a164_44 e = .matched ↔ backed check_c30e87c6a164_44 e :=
  matched_iff check_c30e87c6a164_44 e
example : tests check_c30e87c6a164_44 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第五条（节选）　市、县（市）区人民政府、有关部门和用水单位，应当开展节约用水宣传教育，
同一记录办理事项核对
-/
def check_218386b4a27e_5 : Rule :=
  ⟨"市、县（市）区人民政府、有关部门和用水单位，应当", false, .actCarryOut, "节约用水宣传教育"⟩
theorem rule_218386b4a27e_5 (e : Evidence) :
    review check_218386b4a27e_5 e = .matched ↔ backed check_218386b4a27e_5 e :=
  matched_iff check_218386b4a27e_5 e
example : tests check_218386b4a27e_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第十八条（节选）　配套建设的居家养老服务设施应当设置在地上三层以下，
同一记录办理事项核对
-/
def check_de787ca0874e_18 : Rule :=
  ⟨"配套建设的居家养老服务设施应当", false, .actSetUp, "在地上三层以下"⟩
theorem rule_de787ca0874e_18 (e : Evidence) :
    review check_de787ca0874e_18 e = .matched ↔ backed check_de787ca0874e_18 e :=
  matched_iff check_de787ca0874e_18 e
example : tests check_de787ca0874e_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第九条（节选）　市、县区、开发区工会应当设立工会劳动法律监督委员会，
同一记录办理事项核对
-/
def check_d12ec12d1618_9 : Rule :=
  ⟨"市、县区、开发区工会应当", false, .actCreate, "工会劳动法律监督委员会"⟩
theorem rule_d12ec12d1618_9 (e : Evidence) :
    review check_d12ec12d1618_9 e = .matched ↔ backed check_d12ec12d1618_9 e :=
  matched_iff check_d12ec12d1618_9 e
example : tests check_d12ec12d1618_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第十条（节选）　对严重损害劳动者合法权益的行为，应当报请所属工会向上级工会报告。
同一记录办理事项核对
-/
def check_d12ec12d1618_10 : Rule :=
  ⟨"对严重损害劳动者合法权益的行为，应当", false, .actRequest, "所属工会向上级工会报告"⟩
theorem rule_d12ec12d1618_10 (e : Evidence) :
    review check_d12ec12d1618_10 e = .matched ↔ backed check_d12ec12d1618_10 e :=
  matched_iff check_d12ec12d1618_10 e
example : tests check_d12ec12d1618_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第六条（节选）　市、县（市）区人民政府应当落实消防安全责任制，
同一记录办理事项核对
-/
def check_d236f17a97c9_6 : Rule :=
  ⟨"市、县（市）区人民政府应当", false, .actImplement, "消防安全责任制"⟩
theorem rule_d236f17a97c9_6 (e : Evidence) :
    review check_d236f17a97c9_6 e = .matched ↔ backed check_d236f17a97c9_6 e :=
  matched_iff check_d236f17a97c9_6 e
example : tests check_d236f17a97c9_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第八条（节选）　任何单位和个人都应当遵守生活垃圾减量和分类的有关规定，
同一记录办理事项核对
-/
def check_e29b95f24a95_8 : Rule :=
  ⟨"任何单位和个人都应当", false, .actObserve, "生活垃圾减量和分类的有关规定"⟩
theorem rule_e29b95f24a95_8 (e : Evidence) :
    review check_e29b95f24a95_8 e = .matched ↔ backed check_e29b95f24a95_8 e :=
  matched_iff check_e29b95f24a95_8 e
example : tests check_e29b95f24a95_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第三条（节选）　知识产权保护与促进工作应当遵循法治保障、严格保护，
同一记录办理事项核对
-/
def check_f5d3abf38a96_3 : Rule :=
  ⟨"知识产权保护与促进工作应当", false, .actFollow, "法治保障、严格保护"⟩
theorem rule_f5d3abf38a96_3 (e : Evidence) :
    review check_f5d3abf38a96_3 e = .matched ↔ backed check_f5d3abf38a96_3 e :=
  matched_iff check_f5d3abf38a96_3 e
example : tests check_f5d3abf38a96_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第四条（节选）　绿色建筑发展应当遵循政府引导、市场推动，
同一记录办理事项核对
-/
def check_70211215ceab_4 : Rule :=
  ⟨"绿色建筑发展应当", false, .actFollow, "政府引导、市场推动"⟩
theorem rule_70211215ceab_4 (e : Evidence) :
    review check_70211215ceab_4 e = .matched ↔ backed check_70211215ceab_4 e :=
  matched_iff check_70211215ceab_4 e
example : tests check_70211215ceab_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第四十条（节选）　市、县（市）区人民政府应当安排资金，
同一记录办理事项核对
-/
def check_70211215ceab_40 : Rule :=
  ⟨"市、县（市）区人民政府应当", false, .actArrange, "资金"⟩
theorem rule_70211215ceab_40 (e : Evidence) :
    review check_70211215ceab_40 e = .matched ↔ backed check_70211215ceab_40 e :=
  matched_iff check_70211215ceab_40 e
example : tests check_70211215ceab_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第二十六条（节选）　城市轨道交通、铁路、枢纽变压站、供水、供电、供气、供油、供热等可能发生严重次生灾害的设施，应当设置地震紧急自动处置技术系统。
同一记录办理事项核对
-/
def check_4c977261ece8_26 : Rule :=
  ⟨"城市轨道交通、铁路、枢纽变压站、供水、供电、供气、供油、供热等可能发生严重次生灾害的设施，应当", false, .actSetUp, "地震紧急自动处置技术系统"⟩
theorem rule_4c977261ece8_26 (e : Evidence) :
    review check_4c977261ece8_26 e = .matched ↔ backed check_4c977261ece8_26 e :=
  matched_iff check_4c977261ece8_26 e
example : tests check_4c977261ece8_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第二十三条（节选）　市、县(区)人民政府在本级预算执行中，确需对预算进行调整的，应当编制预算调整方案，
同一记录办理事项核对
-/
def check_b0a200cd1d0b_23 : Rule :=
  ⟨"市、县(区)人民政府在本级预算执行中，确需对预算进行调整的，应当", false, .actPrepare, "预算调整方案"⟩
theorem rule_b0a200cd1d0b_23 (e : Evidence) :
    review check_b0a200cd1d0b_23 e = .matched ↔ backed check_b0a200cd1d0b_23 e :=
  matched_iff check_b0a200cd1d0b_23 e
example : tests check_b0a200cd1d0b_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

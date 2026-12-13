import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第二十九条（节选）　市12345热线工作机构应当通过开通助企服务专线、专用通道，设置助企服务专席等方式，建立专席受理、专席解答、专单转办、专项督办、专人回访、专题报告的助企服务机制，确保企业、个体工商户、农民专业合作社等经营主体的诉求高效响应、闭环办理。
应为事项正反记录核对
-/
def check_1880feb9a82f_29 : Rule :=
  ⟨"市12345热线工作机构", .duty, "通过开通助企服务专线、专用通道，设置助企服务专席等方式，建立专席受理、专席解答、专单转办、专项督办、专人回访、专题报告的助企服务机制，确保企业、个体工商户、农民专业合作社等经营主体的诉求高效响应、闭环办理"⟩
theorem rule_1880feb9a82f_29 (e : Evidence) :
    (review check_1880feb9a82f_29 e = present check_1880feb9a82f_29.mode ↔ eligible check_1880feb9a82f_29 e ∧
      e.confirms check_1880feb9a82f_29.conduct = .yes ∧ e.refutes check_1880feb9a82f_29.conduct = .no) ∧
    (review check_1880feb9a82f_29 e = absent check_1880feb9a82f_29.mode ↔ eligible check_1880feb9a82f_29 e ∧
      e.confirms check_1880feb9a82f_29.conduct = .no ∧ e.refutes check_1880feb9a82f_29.conduct = .yes) ∧
    (review check_1880feb9a82f_29 e = .conflict ↔ eligible check_1880feb9a82f_29 e ∧
      e.confirms check_1880feb9a82f_29.conduct = .yes ∧ e.refutes check_1880feb9a82f_29.conduct = .yes) :=
  outcomes check_1880feb9a82f_29 e
example : tests check_1880feb9a82f_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第三十五条（节选）　对农村公路造成损坏的，应当按照损坏程度给予补偿。
应为事项正反记录核对
-/
def check_ac3e881e7463_35 : Rule :=
  ⟨"对农村公路造成损坏的，", .duty, "按照损坏程度给予补偿"⟩
theorem rule_ac3e881e7463_35 (e : Evidence) :
    (review check_ac3e881e7463_35 e = present check_ac3e881e7463_35.mode ↔ eligible check_ac3e881e7463_35 e ∧
      e.confirms check_ac3e881e7463_35.conduct = .yes ∧ e.refutes check_ac3e881e7463_35.conduct = .no) ∧
    (review check_ac3e881e7463_35 e = absent check_ac3e881e7463_35.mode ↔ eligible check_ac3e881e7463_35 e ∧
      e.confirms check_ac3e881e7463_35.conduct = .no ∧ e.refutes check_ac3e881e7463_35.conduct = .yes) ∧
    (review check_ac3e881e7463_35 e = .conflict ↔ eligible check_ac3e881e7463_35 e ∧
      e.confirms check_ac3e881e7463_35.conduct = .yes ∧ e.refutes check_ac3e881e7463_35.conduct = .yes) :=
  outcomes check_ac3e881e7463_35 e
example : tests check_ac3e881e7463_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第十九条（节选）　起草法规草案应当广泛征求意见。
应为事项正反记录核对
-/
def check_f42f8f9dbd44_19 : Rule :=
  ⟨"起草法规草案", .duty, "广泛征求意见"⟩
theorem rule_f42f8f9dbd44_19 (e : Evidence) :
    (review check_f42f8f9dbd44_19 e = present check_f42f8f9dbd44_19.mode ↔ eligible check_f42f8f9dbd44_19 e ∧
      e.confirms check_f42f8f9dbd44_19.conduct = .yes ∧ e.refutes check_f42f8f9dbd44_19.conduct = .no) ∧
    (review check_f42f8f9dbd44_19 e = absent check_f42f8f9dbd44_19.mode ↔ eligible check_f42f8f9dbd44_19 e ∧
      e.confirms check_f42f8f9dbd44_19.conduct = .no ∧ e.refutes check_f42f8f9dbd44_19.conduct = .yes) ∧
    (review check_f42f8f9dbd44_19 e = .conflict ↔ eligible check_f42f8f9dbd44_19 e ∧
      e.confirms check_f42f8f9dbd44_19.conduct = .yes ∧ e.refutes check_f42f8f9dbd44_19.conduct = .yes) :=
  outcomes check_f42f8f9dbd44_19 e
example : tests check_f42f8f9dbd44_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三十条（节选）　实施城乡规划应当依照《中华人民共和国城乡规划法》、《河北省城乡规划条例》等法律、法规的规定，根据当地经济社会发展水平，量力而行，尊重群众意愿，有计划、分步骤地组织进行。
应为事项正反记录核对
-/
def check_67ab0d795a1d_30 : Rule :=
  ⟨"实施城乡规划", .duty, "依照《中华人民共和国城乡规划法》、《河北省城乡规划条例》等法律、法规的规定，根据当地经济社会发展水平，量力而行，尊重群众意愿，有计划、分步骤地组织进行"⟩
theorem rule_67ab0d795a1d_30 (e : Evidence) :
    (review check_67ab0d795a1d_30 e = present check_67ab0d795a1d_30.mode ↔ eligible check_67ab0d795a1d_30 e ∧
      e.confirms check_67ab0d795a1d_30.conduct = .yes ∧ e.refutes check_67ab0d795a1d_30.conduct = .no) ∧
    (review check_67ab0d795a1d_30 e = absent check_67ab0d795a1d_30.mode ↔ eligible check_67ab0d795a1d_30 e ∧
      e.confirms check_67ab0d795a1d_30.conduct = .no ∧ e.refutes check_67ab0d795a1d_30.conduct = .yes) ∧
    (review check_67ab0d795a1d_30 e = .conflict ↔ eligible check_67ab0d795a1d_30 e ∧
      e.confirms check_67ab0d795a1d_30.conduct = .yes ∧ e.refutes check_67ab0d795a1d_30.conduct = .yes) :=
  outcomes check_67ab0d795a1d_30 e
example : tests check_67ab0d795a1d_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第二十三条（节选）　市、县级人民政府发展改革部门应当根据经济社会发展状况，依照法定程序制定或者调整城市供水价格，报同级人民政府批准后及时向社会公布并组织实施。
应为事项正反记录核对
-/
def check_8f7c494d0a49_23 : Rule :=
  ⟨"市、县级人民政府发展改革部门", .duty, "根据经济社会发展状况，依照法定程序制定或者调整城市供水价格，报同级人民政府批准后及时向社会公布并组织实施"⟩
theorem rule_8f7c494d0a49_23 (e : Evidence) :
    (review check_8f7c494d0a49_23 e = present check_8f7c494d0a49_23.mode ↔ eligible check_8f7c494d0a49_23 e ∧
      e.confirms check_8f7c494d0a49_23.conduct = .yes ∧ e.refutes check_8f7c494d0a49_23.conduct = .no) ∧
    (review check_8f7c494d0a49_23 e = absent check_8f7c494d0a49_23.mode ↔ eligible check_8f7c494d0a49_23 e ∧
      e.confirms check_8f7c494d0a49_23.conduct = .no ∧ e.refutes check_8f7c494d0a49_23.conduct = .yes) ∧
    (review check_8f7c494d0a49_23 e = .conflict ↔ eligible check_8f7c494d0a49_23 e ∧
      e.confirms check_8f7c494d0a49_23.conduct = .yes ∧ e.refutes check_8f7c494d0a49_23.conduct = .yes) :=
  outcomes check_8f7c494d0a49_23 e
example : tests check_8f7c494d0a49_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第四十条（节选）　国家机关、企业事业单位、社会组织应当结合实际参加各种文明行为促进活动，对本单位职工的文明行为进行鼓励和表扬。
应为事项正反记录核对
-/
def check_0630051f09c8_40 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织", .duty, "结合实际参加各种文明行为促进活动，对本单位职工的文明行为进行鼓励和表扬"⟩
theorem rule_0630051f09c8_40 (e : Evidence) :
    (review check_0630051f09c8_40 e = present check_0630051f09c8_40.mode ↔ eligible check_0630051f09c8_40 e ∧
      e.confirms check_0630051f09c8_40.conduct = .yes ∧ e.refutes check_0630051f09c8_40.conduct = .no) ∧
    (review check_0630051f09c8_40 e = absent check_0630051f09c8_40.mode ↔ eligible check_0630051f09c8_40 e ∧
      e.confirms check_0630051f09c8_40.conduct = .no ∧ e.refutes check_0630051f09c8_40.conduct = .yes) ∧
    (review check_0630051f09c8_40 e = .conflict ↔ eligible check_0630051f09c8_40 e ∧
      e.confirms check_0630051f09c8_40.conduct = .yes ∧ e.refutes check_0630051f09c8_40.conduct = .yes) :=
  outcomes check_0630051f09c8_40 e
example : tests check_0630051f09c8_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第十九条（节选）　向档案馆移交、捐赠档案的单位和个人，可以优先和免费利用相应的档案。
可选事项正反记录核对
-/
def check_1ee9238dac74_19 : Rule :=
  ⟨"向档案馆移交、捐赠档案的单位和个人，", .choice, "优先和免费利用相应的档案"⟩
theorem rule_1ee9238dac74_19 (e : Evidence) :
    (review check_1ee9238dac74_19 e = present check_1ee9238dac74_19.mode ↔ eligible check_1ee9238dac74_19 e ∧
      e.confirms check_1ee9238dac74_19.conduct = .yes ∧ e.refutes check_1ee9238dac74_19.conduct = .no) ∧
    (review check_1ee9238dac74_19 e = absent check_1ee9238dac74_19.mode ↔ eligible check_1ee9238dac74_19 e ∧
      e.confirms check_1ee9238dac74_19.conduct = .no ∧ e.refutes check_1ee9238dac74_19.conduct = .yes) ∧
    (review check_1ee9238dac74_19 e = .conflict ↔ eligible check_1ee9238dac74_19 e ∧
      e.confirms check_1ee9238dac74_19.conduct = .yes ∧ e.refutes check_1ee9238dac74_19.conduct = .yes) :=
  outcomes check_1ee9238dac74_19 e
example : tests check_1ee9238dac74_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第三条（节选）　爱国卫生与健康促进工作应当以人民健康为中心，坚持党委领导、政府主导、多部门协作、全社会参与的统筹协调工作机制，实行属地管理、预防为主、群防群控、依法科学治理、全民共建共治共享，构建大卫生、大健康治理格局。
应为事项正反记录核对
-/
def check_7a147b275d23_3 : Rule :=
  ⟨"爱国卫生与健康促进工作", .duty, "以人民健康为中心，坚持党委领导、政府主导、多部门协作、全社会参与的统筹协调工作机制，实行属地管理、预防为主、群防群控、依法科学治理、全民共建共治共享，构建大卫生、大健康治理格局"⟩
theorem rule_7a147b275d23_3 (e : Evidence) :
    (review check_7a147b275d23_3 e = present check_7a147b275d23_3.mode ↔ eligible check_7a147b275d23_3 e ∧
      e.confirms check_7a147b275d23_3.conduct = .yes ∧ e.refutes check_7a147b275d23_3.conduct = .no) ∧
    (review check_7a147b275d23_3 e = absent check_7a147b275d23_3.mode ↔ eligible check_7a147b275d23_3 e ∧
      e.confirms check_7a147b275d23_3.conduct = .no ∧ e.refutes check_7a147b275d23_3.conduct = .yes) ∧
    (review check_7a147b275d23_3 e = .conflict ↔ eligible check_7a147b275d23_3 e ∧
      e.confirms check_7a147b275d23_3.conduct = .yes ∧ e.refutes check_7a147b275d23_3.conduct = .yes) :=
  outcomes check_7a147b275d23_3 e
example : tests check_7a147b275d23_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第十条（节选）　各类市场主体应当在社会和经济活动中恪守诚实信用原则，依法诚信经营，尊重契约精神，履行合同义务，遵守信用承诺。
应为事项正反记录核对
-/
def check_a34b40b41280_10 : Rule :=
  ⟨"各类市场主体", .duty, "在社会和经济活动中恪守诚实信用原则，依法诚信经营，尊重契约精神，履行合同义务，遵守信用承诺"⟩
theorem rule_a34b40b41280_10 (e : Evidence) :
    (review check_a34b40b41280_10 e = present check_a34b40b41280_10.mode ↔ eligible check_a34b40b41280_10 e ∧
      e.confirms check_a34b40b41280_10.conduct = .yes ∧ e.refutes check_a34b40b41280_10.conduct = .no) ∧
    (review check_a34b40b41280_10 e = absent check_a34b40b41280_10.mode ↔ eligible check_a34b40b41280_10 e ∧
      e.confirms check_a34b40b41280_10.conduct = .no ∧ e.refutes check_a34b40b41280_10.conduct = .yes) ∧
    (review check_a34b40b41280_10 e = .conflict ↔ eligible check_a34b40b41280_10 e ∧
      e.confirms check_a34b40b41280_10.conduct = .yes ∧ e.refutes check_a34b40b41280_10.conduct = .yes) :=
  outcomes check_a34b40b41280_10 e
example : tests check_a34b40b41280_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第三十四条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织应当在市场监管和公共服务的市场准入、资质认定、政策扶持等方面推动实施信用分级分类监管，根据监管对象信用等级高低采取差异化的监管措施。
应为事项正反记录核对
-/
def check_a34b40b41280_34 : Rule :=
  ⟨"国家机关、法律法规授权的具有管理公共事务职能的组织", .duty, "在市场监管和公共服务的市场准入、资质认定、政策扶持等方面推动实施信用分级分类监管，根据监管对象信用等级高低采取差异化的监管措施"⟩
theorem rule_a34b40b41280_34 (e : Evidence) :
    (review check_a34b40b41280_34 e = present check_a34b40b41280_34.mode ↔ eligible check_a34b40b41280_34 e ∧
      e.confirms check_a34b40b41280_34.conduct = .yes ∧ e.refutes check_a34b40b41280_34.conduct = .no) ∧
    (review check_a34b40b41280_34 e = absent check_a34b40b41280_34.mode ↔ eligible check_a34b40b41280_34 e ∧
      e.confirms check_a34b40b41280_34.conduct = .no ∧ e.refutes check_a34b40b41280_34.conduct = .yes) ∧
    (review check_a34b40b41280_34 e = .conflict ↔ eligible check_a34b40b41280_34 e ∧
      e.confirms check_a34b40b41280_34.conduct = .yes ∧ e.refutes check_a34b40b41280_34.conduct = .yes) :=
  outcomes check_a34b40b41280_34 e
example : tests check_a34b40b41280_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第三十七条（节选）　企业、行业、区域应当成立由双方协商代表等人员组成的监督检查小组，负责对本企业或者本行业、本区域工资集体合同履行情况进行监督检查。
应为事项正反记录核对
-/
def check_eebbfd0624f9_37 : Rule :=
  ⟨"企业、行业、区域", .duty, "成立由双方协商代表等人员组成的监督检查小组，负责对本企业或者本行业、本区域工资集体合同履行情况进行监督检查"⟩
theorem rule_eebbfd0624f9_37 (e : Evidence) :
    (review check_eebbfd0624f9_37 e = present check_eebbfd0624f9_37.mode ↔ eligible check_eebbfd0624f9_37 e ∧
      e.confirms check_eebbfd0624f9_37.conduct = .yes ∧ e.refutes check_eebbfd0624f9_37.conduct = .no) ∧
    (review check_eebbfd0624f9_37 e = absent check_eebbfd0624f9_37.mode ↔ eligible check_eebbfd0624f9_37 e ∧
      e.confirms check_eebbfd0624f9_37.conduct = .no ∧ e.refutes check_eebbfd0624f9_37.conduct = .yes) ∧
    (review check_eebbfd0624f9_37 e = .conflict ↔ eligible check_eebbfd0624f9_37 e ∧
      e.confirms check_eebbfd0624f9_37.conduct = .yes ∧ e.refutes check_eebbfd0624f9_37.conduct = .yes) :=
  outcomes check_eebbfd0624f9_37 e
example : tests check_eebbfd0624f9_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

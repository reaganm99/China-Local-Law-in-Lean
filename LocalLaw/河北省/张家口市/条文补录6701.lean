import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第二十二条（节选）　城市施工现场应当设置围挡设施，
同一记录办理事项核对
-/
def check_7241e41a0088_22 : Rule :=
  ⟨"城市施工现场应当", false, .actSetUp, "围挡设施"⟩
theorem rule_7241e41a0088_22 (e : Evidence) :
    review check_7241e41a0088_22 e = .matched ↔ backed check_7241e41a0088_22 e :=
  matched_iff check_7241e41a0088_22 e
example : tests check_7241e41a0088_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第十五条（节选）　城市园林绿化优先利用再生水和雨水，采用自来水浇灌的应当执行最低水价。
同一记录办理事项核对
-/
def check_61063d1d4b35_15 : Rule :=
  ⟨"城市园林绿化优先利用再生水和雨水，采用自来水浇灌的应当", false, .actExecute, "最低水价"⟩
theorem rule_61063d1d4b35_15 (e : Evidence) :
    review check_61063d1d4b35_15 e = .matched ↔ backed check_61063d1d4b35_15 e :=
  matched_iff check_61063d1d4b35_15 e
example : tests check_61063d1d4b35_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第二十六条（节选）　建设单位在业主、业主大会选聘物业服务人之前与物业服务人签订的书面前期物业服务合同，以及由业主、业主大会选聘的物业服务人与业主签订的物业服务合同，应当明确约定安全管理服务事项。
同一记录办理事项核对
-/
def check_6bddf5aebdfd_26 : Rule :=
  ⟨"建设单位在业主、业主大会选聘物业服务人之前与物业服务人签订的书面前期物业服务合同，以及由业主、业主大会选聘的物业服务人与业主签订的物业服务合同，应当", false, .actSpecify, "约定安全管理服务事项"⟩
theorem rule_6bddf5aebdfd_26 (e : Evidence) :
    review check_6bddf5aebdfd_26 e = .matched ↔ backed check_6bddf5aebdfd_26 e :=
  matched_iff check_6bddf5aebdfd_26 e
example : tests check_6bddf5aebdfd_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第十一条（节选）　市、县级人民政府及有关部门、企事业单位等应当采取节能减排、清洁能源利用、生态保护和修复、城乡绿化等措施保护气候资源，
同一记录办理事项核对
-/
def check_cdee6ecf3ff7_11 : Rule :=
  ⟨"市、县级人民政府及有关部门、企事业单位等应当", false, .actTake, "节能减排、清洁能源利用、生态保护和修复、城乡绿化等措施保护气候资源"⟩
theorem rule_cdee6ecf3ff7_11 (e : Evidence) :
    review check_cdee6ecf3ff7_11 e = .matched ↔ backed check_cdee6ecf3ff7_11 e :=
  matched_iff check_cdee6ecf3ff7_11 e
example : tests check_cdee6ecf3ff7_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第十五条（节选）　市、县级人民政府或者有关部门应当建立河道及入库水质监测系统，
同一记录办理事项核对
-/
def check_2d43a677dec4_15 : Rule :=
  ⟨"市、县级人民政府或者有关部门应当", false, .actBuild, "河道及入库水质监测系统"⟩
theorem rule_2d43a677dec4_15 (e : Evidence) :
    review check_2d43a677dec4_15 e = .matched ↔ backed check_2d43a677dec4_15 e :=
  matched_iff check_2d43a677dec4_15 e
example : tests check_2d43a677dec4_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第二十一条（节选）　水库库区土质陡坡、土坎等坍塌部位应当采取防护工程措施，
同一记录办理事项核对
-/
def check_2d43a677dec4_21 : Rule :=
  ⟨"水库库区土质陡坡、土坎等坍塌部位应当", false, .actTake, "防护工程措施"⟩
theorem rule_2d43a677dec4_21 (e : Evidence) :
    review check_2d43a677dec4_21 e = .matched ↔ backed check_2d43a677dec4_21 e :=
  matched_iff check_2d43a677dec4_21 e
example : tests check_2d43a677dec4_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第三十六条（节选）　各级河（湖）长应当落实巡查制度，
同一记录办理事项核对
-/
def check_2d43a677dec4_36 : Rule :=
  ⟨"各级河（湖）长应当", false, .actImplement, "巡查制度"⟩
theorem rule_2d43a677dec4_36 (e : Evidence) :
    review check_2d43a677dec4_36 e = .matched ↔ backed check_2d43a677dec4_36 e :=
  matched_iff check_2d43a677dec4_36 e
example : tests check_2d43a677dec4_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第六十三条（节选）　业主长期空置房屋等物业设施的，应当告知物业服务人，
同一记录办理事项核对
-/
def check_499e39475d2a_63 : Rule :=
  ⟨"业主长期空置房屋等物业设施的，应当", false, .actInform, "物业服务人"⟩
theorem rule_499e39475d2a_63 (e : Evidence) :
    review check_499e39475d2a_63 e = .matched ↔ backed check_499e39475d2a_63 e :=
  matched_iff check_499e39475d2a_63 e
example : tests check_499e39475d2a_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

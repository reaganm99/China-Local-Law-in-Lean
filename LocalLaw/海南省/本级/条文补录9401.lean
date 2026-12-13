import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第三十五条（节选）　补选产生的代表，依照前款规定进行代表资格审查。
按明文援引核对办理
-/
def check_3763467d367c_35 : Rule :=
  ⟨"补选产生的代表，", "依照", "前款规定", "进行代表资格审查", .direct⟩
theorem rule_3763467d367c_35 (e : Evidence) :
    review check_3763467d367c_35 e = success check_3763467d367c_35.mode ↔
    e.scope check_3763467d367c_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3763467d367c_35.authority = .yes ∧ e.version check_3763467d367c_35.authority = .yes ∧
    route check_3763467d367c_35 e = .yes ∧ e.performed check_3763467d367c_35.act = .yes ∧
    e.conformity check_3763467d367c_35.authority check_3763467d367c_35.act = .yes :=
  success_iff check_3763467d367c_35 e
example : tests check_3763467d367c_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二十三条（节选）　地方性法规案的提出、审议和表决，按照本省制定与批准地方性法规有关规定执行。
按明文援引核对办理
-/
def check_03894ebd38e9_23 : Rule :=
  ⟨"地方性法规案的提出、审议和表决，", "按照", "本省制定与批准地方性法规有关规定", "执行", .direct⟩
theorem rule_03894ebd38e9_23 (e : Evidence) :
    review check_03894ebd38e9_23 e = success check_03894ebd38e9_23.mode ↔
    e.scope check_03894ebd38e9_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_03894ebd38e9_23.authority = .yes ∧ e.version check_03894ebd38e9_23.authority = .yes ∧
    route check_03894ebd38e9_23 e = .yes ∧ e.performed check_03894ebd38e9_23.act = .yes ∧
    e.conformity check_03894ebd38e9_23.authority check_03894ebd38e9_23.act = .yes :=
  success_iff check_03894ebd38e9_23 e
example : tests check_03894ebd38e9_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第十八条（节选）　省人民代表大会专门委员会、大会议案审查委员会在主席团的领导下，按照本规则的规定，在会议期间履行各自的职责。
按明文援引核对办理
-/
def check_0b5ffb63b6d9_18 : Rule :=
  ⟨"省人民代表大会专门委员会、大会议案审查委员会在主席团的领导下，", "按照", "本规则的规定", "在会议期间履行各自的职责", .direct⟩
theorem rule_0b5ffb63b6d9_18 (e : Evidence) :
    review check_0b5ffb63b6d9_18 e = success check_0b5ffb63b6d9_18.mode ↔
    e.scope check_0b5ffb63b6d9_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0b5ffb63b6d9_18.authority = .yes ∧ e.version check_0b5ffb63b6d9_18.authority = .yes ∧
    route check_0b5ffb63b6d9_18 e = .yes ∧ e.performed check_0b5ffb63b6d9_18.act = .yes ∧
    e.conformity check_0b5ffb63b6d9_18.authority check_0b5ffb63b6d9_18.act = .yes :=
  success_iff check_0b5ffb63b6d9_18 e
example : tests check_0b5ffb63b6d9_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第三十条（节选）　地方性法规案的提出、审议，按照本省制定和批准地方性法规有关规定办理。
按明文援引核对办理
-/
def check_0b5ffb63b6d9_30 : Rule :=
  ⟨"地方性法规案的提出、审议，", "按照", "本省制定和批准地方性法规有关规定", "办理", .direct⟩
theorem rule_0b5ffb63b6d9_30 (e : Evidence) :
    review check_0b5ffb63b6d9_30 e = success check_0b5ffb63b6d9_30.mode ↔
    e.scope check_0b5ffb63b6d9_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0b5ffb63b6d9_30.authority = .yes ∧ e.version check_0b5ffb63b6d9_30.authority = .yes ∧
    route check_0b5ffb63b6d9_30 e = .yes ∧ e.performed check_0b5ffb63b6d9_30.act = .yes ∧
    e.conformity check_0b5ffb63b6d9_30.authority check_0b5ffb63b6d9_30.act = .yes :=
  success_iff check_0b5ffb63b6d9_30 e
example : tests check_0b5ffb63b6d9_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第三十五条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_0b5ffb63b6d9_35 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_0b5ffb63b6d9_35 (e : Evidence) :
    review check_0b5ffb63b6d9_35 e = success check_0b5ffb63b6d9_35.mode ↔
    e.scope check_0b5ffb63b6d9_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0b5ffb63b6d9_35.authority = .yes ∧ e.version check_0b5ffb63b6d9_35.authority = .yes ∧
    route check_0b5ffb63b6d9_35 e = .yes ∧ e.performed check_0b5ffb63b6d9_35.act = .yes ∧
    e.conformity check_0b5ffb63b6d9_35.authority check_0b5ffb63b6d9_35.act = .yes :=
  success_iff check_0b5ffb63b6d9_35 e
example : tests check_0b5ffb63b6d9_35 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第二十三条（节选）　辅警因工负伤、致残、死亡或者患职业病的，按照《工伤保险条例》等有关规定享受工伤保险待遇。
按明文援引核对办理
-/
def check_1f63e24732fc_23 : Rule :=
  ⟨"辅警因工负伤、致残、死亡或者患职业病的，", "按照", "《工伤保险条例》等有关规定", "享受工伤保险待遇", .direct⟩
theorem rule_1f63e24732fc_23 (e : Evidence) :
    review check_1f63e24732fc_23 e = success check_1f63e24732fc_23.mode ↔
    e.scope check_1f63e24732fc_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1f63e24732fc_23.authority = .yes ∧ e.version check_1f63e24732fc_23.authority = .yes ∧
    route check_1f63e24732fc_23 e = .yes ∧ e.performed check_1f63e24732fc_23.act = .yes ∧
    e.conformity check_1f63e24732fc_23.authority check_1f63e24732fc_23.act = .yes :=
  success_iff check_1f63e24732fc_23 e
example : tests check_1f63e24732fc_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第二十一条（节选）　公路养护大修、中修工程应当由公路管理机构根据有关规定采取公开招标投标的方式，择优选定养护作业单位。
按明文援引核对办理
-/
def check_d41770e9370c_21 : Rule :=
  ⟨"公路养护大修、中修工程应当由公路管理机构", "根据", "有关规定", "采取公开招标投标的方式，择优选定养护作业单位", .direct⟩
theorem rule_d41770e9370c_21 (e : Evidence) :
    review check_d41770e9370c_21 e = success check_d41770e9370c_21.mode ↔
    e.scope check_d41770e9370c_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d41770e9370c_21.authority = .yes ∧ e.version check_d41770e9370c_21.authority = .yes ∧
    route check_d41770e9370c_21 e = .yes ∧ e.performed check_d41770e9370c_21.act = .yes ∧
    e.conformity check_d41770e9370c_21.authority check_d41770e9370c_21.act = .yes :=
  success_iff check_d41770e9370c_21 e
example : tests check_d41770e9370c_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第十五条（节选）　养老机构终止的，应当向实施许可的民政部门提交经入住老年人或者其代理人同意的安置方案后，按照有关规定办理许可注销手续。
按明文援引核对办理
-/
def check_0d894aa28dd8_15 : Rule :=
  ⟨"养老机构终止的，应当向实施许可的民政部门提交经入住老年人或者其代理人同意的安置方案后，", "按照", "有关规定", "办理许可注销手续", .direct⟩
theorem rule_0d894aa28dd8_15 (e : Evidence) :
    review check_0d894aa28dd8_15 e = success check_0d894aa28dd8_15.mode ↔
    e.scope check_0d894aa28dd8_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0d894aa28dd8_15.authority = .yes ∧ e.version check_0d894aa28dd8_15.authority = .yes ∧
    route check_0d894aa28dd8_15 e = .yes ∧ e.performed check_0d894aa28dd8_15.act = .yes ∧
    e.conformity check_0d894aa28dd8_15.authority check_0d894aa28dd8_15.act = .yes :=
  success_iff check_0d894aa28dd8_15 e
example : tests check_0d894aa28dd8_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第五十八条（节选）　为了保障选民自由行使选举权和被选举权，对在选举中有破坏行为的，根据《选举法》有关规定予以制裁。
按明文援引核对办理
-/
def check_0c99e12c1a6d_58 : Rule :=
  ⟨"为了保障选民自由行使选举权和被选举权，对在选举中有破坏行为的，", "根据", "《选举法》有关规定", "予以制裁", .direct⟩
theorem rule_0c99e12c1a6d_58 (e : Evidence) :
    review check_0c99e12c1a6d_58 e = success check_0c99e12c1a6d_58.mode ↔
    e.scope check_0c99e12c1a6d_58.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0c99e12c1a6d_58.authority = .yes ∧ e.version check_0c99e12c1a6d_58.authority = .yes ∧
    route check_0c99e12c1a6d_58 e = .yes ∧ e.performed check_0c99e12c1a6d_58.act = .yes ∧
    e.conformity check_0c99e12c1a6d_58.authority check_0c99e12c1a6d_58.act = .yes :=
  success_iff check_0c99e12c1a6d_58 e
example : tests check_0c99e12c1a6d_58 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第三十八条（节选）　因教学、科研以及其他特殊需要饲养的，按照有关规定执行。
按明文援引核对办理
-/
def check_062b51c15ee9_38 : Rule :=
  ⟨"因教学、科研以及其他特殊需要饲养的，", "按照", "有关规定", "执行", .direct⟩
theorem rule_062b51c15ee9_38 (e : Evidence) :
    review check_062b51c15ee9_38 e = success check_062b51c15ee9_38.mode ↔
    e.scope check_062b51c15ee9_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_062b51c15ee9_38.authority = .yes ∧ e.version check_062b51c15ee9_38.authority = .yes ∧
    route check_062b51c15ee9_38 e = .yes ∧ e.performed check_062b51c15ee9_38.act = .yes ∧
    e.conformity check_062b51c15ee9_38.authority check_062b51c15ee9_38.act = .yes :=
  success_iff check_062b51c15ee9_38 e
example : tests check_062b51c15ee9_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第十七条（节选）　退休人员的个人账户资金依照有关规定由统筹基金定额划入。
按明文援引核对办理
-/
def check_42f4603e0bfc_17 : Rule :=
  ⟨"退休人员的个人账户资金", "依照", "有关规定", "由统筹基金定额划入", .direct⟩
theorem rule_42f4603e0bfc_17 (e : Evidence) :
    review check_42f4603e0bfc_17 e = success check_42f4603e0bfc_17.mode ↔
    e.scope check_42f4603e0bfc_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_42f4603e0bfc_17.authority = .yes ∧ e.version check_42f4603e0bfc_17.authority = .yes ∧
    route check_42f4603e0bfc_17 e = .yes ∧ e.performed check_42f4603e0bfc_17.act = .yes ∧
    e.conformity check_42f4603e0bfc_17.authority check_42f4603e0bfc_17.act = .yes :=
  success_iff check_42f4603e0bfc_17 e
example : tests check_42f4603e0bfc_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第二条（节选）　外国人在本省范围内就业的，参照本条例规定参加生育保险。
按参照援引核对办理
-/
def check_fb8c9920aa3f_2 : Rule :=
  ⟨"外国人在本省范围内就业的，", "参照", "本条例规定", "参加生育保险", .analogous⟩
theorem rule_fb8c9920aa3f_2 (e : Evidence) :
    review check_fb8c9920aa3f_2 e = success check_fb8c9920aa3f_2.mode ↔
    e.scope check_fb8c9920aa3f_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fb8c9920aa3f_2.authority = .yes ∧ e.version check_fb8c9920aa3f_2.authority = .yes ∧
    route check_fb8c9920aa3f_2 e = .yes ∧ e.performed check_fb8c9920aa3f_2.act = .yes ∧
    e.conformity check_fb8c9920aa3f_2.authority check_fb8c9920aa3f_2.act = .yes :=
  success_iff check_fb8c9920aa3f_2 e
example : tests check_fb8c9920aa3f_2 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第五条（节选）　农村土地依照《农村土地承包法》第十二条的规定由村集体经济组织、村民委员会或者村民小组进行发包。
按明文援引核对办理
-/
def check_12f4262db827_5 : Rule :=
  ⟨"农村土地", "依照", "《农村土地承包法》第十二条的规定", "由村集体经济组织、村民委员会或者村民小组进行发包", .direct⟩
theorem rule_12f4262db827_5 (e : Evidence) :
    review check_12f4262db827_5 e = success check_12f4262db827_5.mode ↔
    e.scope check_12f4262db827_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_12f4262db827_5.authority = .yes ∧ e.version check_12f4262db827_5.authority = .yes ∧
    route check_12f4262db827_5 e = .yes ∧ e.performed check_12f4262db827_5.act = .yes ∧
    e.conformity check_12f4262db827_5.authority check_12f4262db827_5.act = .yes :=
  success_iff check_12f4262db827_5 e
example : tests check_12f4262db827_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第二条（节选）　人大常委会依照监督法等有关法律、法规和本办法的规定，行使监督职权。
按明文援引核对办理
-/
def check_2bb9efee1002_2 : Rule :=
  ⟨"人大常委会", "依照", "监督法等有关法律、法规和本办法的规定", "行使监督职权", .direct⟩
theorem rule_2bb9efee1002_2 (e : Evidence) :
    review check_2bb9efee1002_2 e = success check_2bb9efee1002_2.mode ↔
    e.scope check_2bb9efee1002_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2bb9efee1002_2.authority = .yes ∧ e.version check_2bb9efee1002_2.authority = .yes ∧
    route check_2bb9efee1002_2 e = .yes ∧ e.performed check_2bb9efee1002_2.act = .yes ∧
    e.conformity check_2bb9efee1002_2.authority check_2bb9efee1002_2.act = .yes :=
  success_iff check_2bb9efee1002_2 e
example : tests check_2bb9efee1002_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第十一条（节选）　前款规定以外的其他企业、民办非企业单位和事业单位的工会依照法律规定，通过职工大会、职工代表大会或者集体协商、厂务公开、职工议事会、业主与职工共商等与本单位相适应的形式，组织职工参与本单位的民主管理。
按明文援引核对办理
-/
def check_b30070b3e33a_11 : Rule :=
  ⟨"前款规定以外的其他企业、民办非企业单位和事业单位的工会", "依照", "法律规定", "通过职工大会、职工代表大会或者集体协商、厂务公开、职工议事会、业主与职工共商等与本单位相适应的形式，组织职工参与本单位的民主管理", .direct⟩
theorem rule_b30070b3e33a_11 (e : Evidence) :
    review check_b30070b3e33a_11 e = success check_b30070b3e33a_11.mode ↔
    e.scope check_b30070b3e33a_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b30070b3e33a_11.authority = .yes ∧ e.version check_b30070b3e33a_11.authority = .yes ∧
    route check_b30070b3e33a_11 e = .yes ∧ e.performed check_b30070b3e33a_11.act = .yes ∧
    e.conformity check_b30070b3e33a_11.authority check_b30070b3e33a_11.act = .yes :=
  success_iff check_b30070b3e33a_11 e
example : tests check_b30070b3e33a_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第二十三条（节选）　监事会成员中的职工代表比例依照《中华人民共和国公司法》的规定执行。
按明文援引核对办理
-/
def check_b30070b3e33a_23 : Rule :=
  ⟨"监事会成员中的职工代表比例", "依照", "《中华人民共和国公司法》的规定", "执行", .direct⟩
theorem rule_b30070b3e33a_23 (e : Evidence) :
    review check_b30070b3e33a_23 e = success check_b30070b3e33a_23.mode ↔
    e.scope check_b30070b3e33a_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b30070b3e33a_23.authority = .yes ∧ e.version check_b30070b3e33a_23.authority = .yes ∧
    route check_b30070b3e33a_23 e = .yes ∧ e.performed check_b30070b3e33a_23.act = .yes ∧
    e.conformity check_b30070b3e33a_23.authority check_b30070b3e33a_23.act = .yes :=
  success_iff check_b30070b3e33a_23 e
example : tests check_b30070b3e33a_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第三条（节选）　村民委员会主任、副主任和委员的选举、职务终止、罢免、辞职、补选，依照《村民委员会组织法》和《海南省村民委员会选举办法》的规定进行。
按明文援引核对办理
-/
def check_c0a2890281fb_3 : Rule :=
  ⟨"村民委员会主任、副主任和委员的选举、职务终止、罢免、辞职、补选，", "依照", "《村民委员会组织法》和《海南省村民委员会选举办法》的规定", "进行", .direct⟩
theorem rule_c0a2890281fb_3 (e : Evidence) :
    review check_c0a2890281fb_3 e = success check_c0a2890281fb_3.mode ↔
    e.scope check_c0a2890281fb_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c0a2890281fb_3.authority = .yes ∧ e.version check_c0a2890281fb_3.authority = .yes ∧
    route check_c0a2890281fb_3 e = .yes ∧ e.performed check_c0a2890281fb_3.act = .yes ∧
    e.conformity check_c0a2890281fb_3.authority check_c0a2890281fb_3.act = .yes :=
  success_iff check_c0a2890281fb_3 e
example : tests check_c0a2890281fb_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第十八条（节选）　负有查处职责的机关及其工作人员还有其他滥用职权、玩忽职守、徇私舞弊、索贿受贿情形的，依照前款规定处理。
按明文援引核对办理
-/
def check_6d3e15d1f6f2_18 : Rule :=
  ⟨"负有查处职责的机关及其工作人员还有其他滥用职权、玩忽职守、徇私舞弊、索贿受贿情形的，", "依照", "前款规定", "处理", .direct⟩
theorem rule_6d3e15d1f6f2_18 (e : Evidence) :
    review check_6d3e15d1f6f2_18 e = success check_6d3e15d1f6f2_18.mode ↔
    e.scope check_6d3e15d1f6f2_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6d3e15d1f6f2_18.authority = .yes ∧ e.version check_6d3e15d1f6f2_18.authority = .yes ∧
    route check_6d3e15d1f6f2_18 e = .yes ∧ e.performed check_6d3e15d1f6f2_18.act = .yes ∧
    e.conformity check_6d3e15d1f6f2_18.authority check_6d3e15d1f6f2_18.act = .yes :=
  success_iff check_6d3e15d1f6f2_18 e
example : tests check_6d3e15d1f6f2_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第七条（节选）　国家级重要湿地补偿标准按照国家有关规定执行，省级重要湿地补偿标准由省人民政府林业主管部门会同有关部门及市、县、自治县人民政府综合考虑湿地面积、保护等级、区位重要性、物种稀缺性和特有性等因素制定。
按明文援引核对办理
-/
def check_edc8d98f497f_7 : Rule :=
  ⟨"国家级重要湿地补偿标准", "按照", "国家有关规定", "执行，省级重要湿地补偿标准由省人民政府林业主管部门会同有关部门及市、县、自治县人民政府综合考虑湿地面积、保护等级、区位重要性、物种稀缺性和特有性等因素制定", .direct⟩
theorem rule_edc8d98f497f_7 (e : Evidence) :
    review check_edc8d98f497f_7 e = success check_edc8d98f497f_7.mode ↔
    e.scope check_edc8d98f497f_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_edc8d98f497f_7.authority = .yes ∧ e.version check_edc8d98f497f_7.authority = .yes ∧
    route check_edc8d98f497f_7 e = .yes ∧ e.performed check_edc8d98f497f_7.act = .yes ∧
    e.conformity check_edc8d98f497f_7.authority check_edc8d98f497f_7.act = .yes :=
  success_iff check_edc8d98f497f_7 e
example : tests check_edc8d98f497f_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第三十五条（节选）　依法由税务机关负责征收的社会保险费、政府非税收入，其征收的保障工作参照本条例有关规定执行。
按参照援引核对办理
-/
def check_4aad6caace83_35 : Rule :=
  ⟨"依法由税务机关负责征收的社会保险费、政府非税收入，其征收的保障工作", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_4aad6caace83_35 (e : Evidence) :
    review check_4aad6caace83_35 e = success check_4aad6caace83_35.mode ↔
    e.scope check_4aad6caace83_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4aad6caace83_35.authority = .yes ∧ e.version check_4aad6caace83_35.authority = .yes ∧
    route check_4aad6caace83_35 e = .yes ∧ e.performed check_4aad6caace83_35.act = .yes ∧
    e.conformity check_4aad6caace83_35.authority check_4aad6caace83_35.act = .yes :=
  success_iff check_4aad6caace83_35 e
example : tests check_4aad6caace83_35 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第三十八条（节选）　在海南自由贸易港内设立的企业因开展国际船舶融资借用外债涉及跨境担保的，可以自行办理担保合同签约，无需事前审批，合同签约后，按照有关规定办理登记。
按明文援引核对办理
-/
def check_b4a055744cc3_38 : Rule :=
  ⟨"在海南自由贸易港内设立的企业因开展国际船舶融资借用外债涉及跨境担保的，可以自行办理担保合同签约，无需事前审批，合同签约后，", "按照", "有关规定", "办理登记", .direct⟩
theorem rule_b4a055744cc3_38 (e : Evidence) :
    review check_b4a055744cc3_38 e = success check_b4a055744cc3_38.mode ↔
    e.scope check_b4a055744cc3_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b4a055744cc3_38.authority = .yes ∧ e.version check_b4a055744cc3_38.authority = .yes ∧
    route check_b4a055744cc3_38 e = .yes ∧ e.performed check_b4a055744cc3_38.act = .yes ∧
    e.conformity check_b4a055744cc3_38.authority check_b4a055744cc3_38.act = .yes :=
  success_iff check_b4a055744cc3_38 e
example : tests check_b4a055744cc3_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

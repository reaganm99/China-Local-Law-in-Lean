import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第三条（节选）　专利促进工作应当遵循激励创造、有效运用、优化服务、科学管理的原则，
并列原则核对
-/
def check_2e1a026705c4_3 : Rule := ⟨.principles, "专利促进工作", "遵循", "激励创造", ["有效运用", "优化服务", "科学管理"]⟩
theorem rule_2e1a026705c4_3 (e : Evidence) :
    review check_2e1a026705c4_3 e = .unmet ↔ gap check_2e1a026705c4_3 e :=
  gap_iff check_2e1a026705c4_3 e
example : tests check_2e1a026705c4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第三条（节选）　人体器官捐献应当遵循自愿、无偿的原则。
并列原则核对
-/
def check_d49b3a6daff5_3 : Rule := ⟨.principles, "人体器官捐献", "遵循", "自愿", ["无偿"]⟩
theorem rule_d49b3a6daff5_3 (e : Evidence) :
    review check_d49b3a6daff5_3 e = .unmet ↔ gap check_d49b3a6daff5_3 e :=
  gap_iff check_d49b3a6daff5_3 e
example : tests check_d49b3a6daff5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三条（节选）　促进人才发展应当坚持党管人才、服务发展大局、突出市场导向、体现分类施策、扩大人才开放的原则，
并列原则核对
-/
def check_78f151ec4977_3 : Rule := ⟨.principles, "促进人才发展", "坚持", "党管人才", ["服务发展大局", "突出市场导向", "体现分类施策", "扩大人才开放"]⟩
theorem rule_78f151ec4977_3 (e : Evidence) :
    review check_78f151ec4977_3 e = .unmet ↔ gap check_78f151ec4977_3 e :=
  gap_iff check_78f151ec4977_3 e
example : tests check_78f151ec4977_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三十六条（节选）　人才使用应当坚持人岗相适、用当其时、人尽其才的原则，
并列原则核对
-/
def check_78f151ec4977_36 : Rule := ⟨.principles, "人才使用", "坚持", "人岗相适", ["用当其时", "人尽其才"]⟩
theorem rule_78f151ec4977_36 (e : Evidence) :
    review check_78f151ec4977_36 e = .unmet ↔ gap check_78f151ec4977_36 e :=
  gap_iff check_78f151ec4977_36 e
example : tests check_78f151ec4977_36 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三十九条（节选）　市和区人民政府及其有关部门制定涉及市场主体权利义务的规范性文件，应当符合法律、法规规定；
规定要求核对
-/
def check_f1fa9058ea0b_39 : Rule := ⟨.provisions, "市和区人民政府及其有关部门制定涉及市场主体权利义务的规范性文件，", "符合", "法律、法规规定", []⟩
theorem rule_f1fa9058ea0b_39 (e : Evidence) :
    review check_f1fa9058ea0b_39 e = .unmet ↔ gap check_f1fa9058ea0b_39 e :=
  gap_iff check_f1fa9058ea0b_39 e
example : tests check_f1fa9058ea0b_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第二十三条（节选）　用户建设受电设施，其工程的设计、建筑、安装、试验和运行，应当符合国家和电力行业标准。
标准规范核对
-/
def check_1932c9dd51bc_23 : Rule := ⟨.technical, "用户建设受电设施，其工程的设计、建筑、安装、试验和运行，", "符合", "国家和电力行业标准", []⟩
theorem rule_1932c9dd51bc_23 (e : Evidence) :
    review check_1932c9dd51bc_23 e = .unmet ↔ gap check_1932c9dd51bc_23 e :=
  gap_iff check_1932c9dd51bc_23 e
example : tests check_1932c9dd51bc_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第六条（节选）　中小企业应当遵守法律、法规和规章，
规定要求核对
-/
def check_fd08311c2ccb_6 : Rule := ⟨.provisions, "中小企业", "遵守", "法律、法规和规章", []⟩
theorem rule_fd08311c2ccb_6 (e : Evidence) :
    review check_fd08311c2ccb_6 e = .unmet ↔ gap check_fd08311c2ccb_6 e :=
  gap_iff check_fd08311c2ccb_6 e
example : tests check_fd08311c2ccb_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第九条（节选）　各类商业建设项目和居住区商业配套项目的选址、规模和业态配置应当符合商业布局规划的要求，
规划方案核对
-/
def check_40171d116b14_9 : Rule := ⟨.planning, "各类商业建设项目和居住区商业配套项目的选址、规模和业态配置", "符合", "商业布局规划的要求", []⟩
theorem rule_40171d116b14_9 (e : Evidence) :
    review check_40171d116b14_9 e = .unmet ↔ gap check_40171d116b14_9 e :=
  gap_iff check_40171d116b14_9 e
example : tests check_40171d116b14_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第三条（节选）　本市促进智能制造发展应当坚持创新驱动、市场主导、融合发展、安全可控、系统推进的原则，
并列原则核对
-/
def check_e318fffd971c_3 : Rule := ⟨.principles, "本市促进智能制造发展", "坚持", "创新驱动", ["市场主导", "融合发展", "安全可控", "系统推进"]⟩
theorem rule_e318fffd971c_3 (e : Evidence) :
    review check_e318fffd971c_3 e = .unmet ↔ gap check_e318fffd971c_3 e :=
  gap_iff check_e318fffd971c_3 e
example : tests check_e318fffd971c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第三条（节选）　本市促进智能网联汽车发展应当遵循创新驱动、市场主导、政府引导、开放合作、公平竞争、包容审慎、安全可控的原则，
并列原则核对
-/
def check_2deb94a4c7e5_3 : Rule := ⟨.principles, "本市促进智能网联汽车发展", "遵循", "创新驱动", ["市场主导", "政府引导", "开放合作", "公平竞争", "包容审慎", "安全可控"]⟩
theorem rule_2deb94a4c7e5_3 (e : Evidence) :
    review check_2deb94a4c7e5_3 e = .unmet ↔ gap check_2deb94a4c7e5_3 e :=
  gap_iff check_2deb94a4c7e5_3 e
example : tests check_2deb94a4c7e5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第三条（节选）　本市促进海水淡化产业发展应当坚持政府引导、市场导向、企业主体、创新驱动的原则，
并列原则核对
-/
def check_7dd19bbaff8f_3 : Rule := ⟨.principles, "本市促进海水淡化产业发展", "坚持", "政府引导", ["市场导向", "企业主体", "创新驱动"]⟩
theorem rule_7dd19bbaff8f_3 (e : Evidence) :
    review check_7dd19bbaff8f_3 e = .unmet ↔ gap check_7dd19bbaff8f_3 e :=
  gap_iff check_7dd19bbaff8f_3 e
example : tests check_7dd19bbaff8f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第四十二条（节选）　本市居民在境内外旅行，应当遵守当地的法律法规，
规定要求核对
-/
def check_11b3d906f18f_42 : Rule := ⟨.provisions, "本市居民在境内外旅行，", "遵守", "当地的法律法规", []⟩
theorem rule_11b3d906f18f_42 (e : Evidence) :
    review check_11b3d906f18f_42 e = .unmet ↔ gap check_11b3d906f18f_42 e :=
  gap_iff check_11b3d906f18f_42 e
example : tests check_11b3d906f18f_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第三条（节选）　全民健身工作应当坚持因地制宜、共建共享、科学文明、保障安全的原则，
并列原则核对
-/
def check_ccea61a72eec_3 : Rule := ⟨.principles, "全民健身工作", "坚持", "因地制宜", ["共建共享", "科学文明", "保障安全"]⟩
theorem rule_ccea61a72eec_3 (e : Evidence) :
    review check_ccea61a72eec_3 e = .unmet ↔ gap check_ccea61a72eec_3 e :=
  gap_iff check_ccea61a72eec_3 e
example : tests check_ccea61a72eec_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第十四条（节选）　公共文化设施的建设用地，应当符合土地利用总体规划和城乡规划，
规划方案核对
-/
def check_41fc1e2ce7db_14 : Rule := ⟨.planning, "公共文化设施的建设用地，", "符合", "土地利用总体规划和城乡规划", []⟩
theorem rule_41fc1e2ce7db_14 (e : Evidence) :
    review check_41fc1e2ce7db_14 e = .unmet ↔ gap check_41fc1e2ce7db_14 e :=
  gap_iff check_41fc1e2ce7db_14 e
example : tests check_41fc1e2ce7db_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第二十五条（节选）　消防车通道的规划设计应当符合国家工程建设消防技术标准要求。
规定要求核对
-/
def check_dfe24e93943f_25 : Rule := ⟨.provisions, "消防车通道的规划设计", "符合", "国家工程建设消防技术标准要求", []⟩
theorem rule_dfe24e93943f_25 (e : Evidence) :
    review check_dfe24e93943f_25 e = .unmet ↔ gap check_dfe24e93943f_25 e :=
  gap_iff check_dfe24e93943f_25 e
example : tests check_dfe24e93943f_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第八条（节选）　公共电信基础设施建设应当坚持统筹规划、合理布局、共建共享、保障安全的原则。
并列原则核对
-/
def check_ee90328799ee_8 : Rule := ⟨.principles, "公共电信基础设施建设", "坚持", "统筹规划", ["合理布局", "共建共享", "保障安全"]⟩
theorem rule_ee90328799ee_8 (e : Evidence) :
    review check_ee90328799ee_8 e = .unmet ↔ gap check_ee90328799ee_8 e :=
  gap_iff check_ee90328799ee_8 e
example : tests check_ee90328799ee_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第十六条（节选）　公共电信基础设施建设应当符合国家电磁辐射安全标准。
标准规范核对
-/
def check_ee90328799ee_16 : Rule := ⟨.technical, "公共电信基础设施建设", "符合", "国家电磁辐射安全标准", []⟩
theorem rule_ee90328799ee_16 (e : Evidence) :
    review check_ee90328799ee_16 e = .unmet ↔ gap check_ee90328799ee_16 e :=
  gap_iff check_ee90328799ee_16 e
example : tests check_ee90328799ee_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第九条（节选）　新建、改建、扩建公园，应当符合城市总体规划、城市绿地系统规划和公园事业发展专项规划，
规划方案核对
-/
def check_f36e820925ef_9 : Rule := ⟨.planning, "新建、改建、扩建公园，", "符合", "城市总体规划、城市绿地系统规划和公园事业发展专项规划", []⟩
theorem rule_f36e820925ef_9 (e : Evidence) :
    review check_f36e820925ef_9 e = .unmet ↔ gap check_f36e820925ef_9 e :=
  gap_iff check_f36e820925ef_9 e
example : tests check_f36e820925ef_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第八条（节选）　公路规划编制应当坚持科学、规范的原则，
并列原则核对
-/
def check_14204e7dde11_8 : Rule := ⟨.principles, "公路规划编制", "坚持", "科学", ["规范"]⟩
theorem rule_14204e7dde11_8 (e : Evidence) :
    review check_14204e7dde11_8 e = .unmet ↔ gap check_14204e7dde11_8 e :=
  gap_iff check_14204e7dde11_8 e
example : tests check_14204e7dde11_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第四十三条（节选）　收费公路服务区应当符合国家及本市规定的经营管理标准和规范。
规定要求核对
-/
def check_14204e7dde11_43 : Rule := ⟨.provisions, "收费公路服务区", "符合", "国家及本市规定的经营管理标准和规范", []⟩
theorem rule_14204e7dde11_43 (e : Evidence) :
    review check_14204e7dde11_43 e = .unmet ↔ gap check_14204e7dde11_43 e :=
  gap_iff check_14204e7dde11_43 e
example : tests check_14204e7dde11_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第四十五条（节选）　乡道、村道发展应当遵循建设好、管理好、养护好、运营好的要求，
规定要求核对
-/
def check_14204e7dde11_45 : Rule := ⟨.provisions, "乡道、村道发展", "遵循", "建设好、管理好、养护好、运营好的要求", []⟩
theorem rule_14204e7dde11_45 (e : Evidence) :
    review check_14204e7dde11_45 e = .unmet ↔ gap check_14204e7dde11_45 e :=
  gap_iff check_14204e7dde11_45 e
example : tests check_14204e7dde11_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第四十九条（节选）　本市公路规划应当符合京津冀协同发展重大国家战略要求，
规定要求核对
-/
def check_14204e7dde11_49 : Rule := ⟨.provisions, "本市公路规划", "符合", "京津冀协同发展重大国家战略要求", []⟩
theorem rule_14204e7dde11_49 (e : Evidence) :
    review check_14204e7dde11_49 e = .unmet ↔ gap check_14204e7dde11_49 e :=
  gap_iff check_14204e7dde11_49 e
example : tests check_14204e7dde11_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第十七条（节选）　生产、销售、使用的农业机械应当符合国家和本市规定的大气污染物排放标准。
标准规范核对
-/
def check_140d55b85f46_17 : Rule := ⟨.technical, "生产、销售、使用的农业机械", "符合", "国家和本市规定的大气污染物排放标准", []⟩
theorem rule_140d55b85f46_17 (e : Evidence) :
    review check_140d55b85f46_17 e = .unmet ↔ gap check_140d55b85f46_17 e :=
  gap_iff check_140d55b85f46_17 e
example : tests check_140d55b85f46_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第十六条（节选）　农药产品标签应当符合《农药产品标签通则》的规定，
规定要求核对
-/
def check_adb92337add6_16 : Rule := ⟨.provisions, "农药产品标签", "符合", "《农药产品标签通则》的规定", []⟩
theorem rule_adb92337add6_16 (e : Evidence) :
    review check_adb92337add6_16 e = .unmet ↔ gap check_adb92337add6_16 e :=
  gap_iff check_adb92337add6_16 e
example : tests check_adb92337add6_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第九条（节选）　新闻媒体应当遵守有关法律、法规规定，
规定要求核对
-/
def check_d66391822e46_9 : Rule := ⟨.provisions, "新闻媒体", "遵守", "有关法律、法规规定", []⟩
theorem rule_d66391822e46_9 (e : Evidence) :
    review check_d66391822e46_9 e = .unmet ↔ gap check_d66391822e46_9 e :=
  gap_iff check_d66391822e46_9 e
example : tests check_d66391822e46_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第二十四条（节选）　在历史文化名城、名镇、名村、街区等保护范围内从事建设活动，应当符合法律、法规和保护规划的要求，
规划方案核对
-/
def check_cb0a147a2168_24 : Rule := ⟨.planning, "在历史文化名城、名镇、名村、街区等保护范围内从事建设活动，", "符合", "法律、法规和保护规划的要求", []⟩
theorem rule_cb0a147a2168_24 (e : Evidence) :
    review check_cb0a147a2168_24 e = .unmet ↔ gap check_cb0a147a2168_24 e :=
  gap_iff check_cb0a147a2168_24 e
example : tests check_cb0a147a2168_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第二十七条（节选）　历史文化名镇、名村、街区建设控制地带内的新建建筑物、构筑物，应当符合保护规划确定的建设控制要求，
规定要求核对
-/
def check_cb0a147a2168_27 : Rule := ⟨.provisions, "历史文化名镇、名村、街区建设控制地带内的新建建筑物、构筑物，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_cb0a147a2168_27 (e : Evidence) :
    review check_cb0a147a2168_27 e = .unmet ↔ gap check_cb0a147a2168_27 e :=
  gap_iff check_cb0a147a2168_27 e
example : tests check_cb0a147a2168_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第四条（节选）　历史风貌建筑的保护工作，应当遵循统一规划、分类管理、有效保护、合理利用的原则。
并列原则核对
-/
def check_69180cb24895_4 : Rule := ⟨.principles, "历史风貌建筑的保护工作，", "遵循", "统一规划", ["分类管理", "有效保护", "合理利用"]⟩
theorem rule_69180cb24895_4 (e : Evidence) :
    review check_69180cb24895_4 e = .unmet ↔ gap check_69180cb24895_4 e :=
  gap_iff check_69180cb24895_4 e
example : tests check_69180cb24895_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第十二条（节选）　图书、期刊出版单位应当遵守《出版管理条例》关于重大选题备案的规定，
规定要求核对
-/
def check_b45572ad6059_12 : Rule := ⟨.provisions, "图书、期刊出版单位", "遵守", "《出版管理条例》关于重大选题备案的规定", []⟩
theorem rule_b45572ad6059_12 (e : Evidence) :
    review check_b45572ad6059_12 e = .unmet ↔ gap check_b45572ad6059_12 e :=
  gap_iff check_b45572ad6059_12 e
example : tests check_b45572ad6059_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第二十九条（节选）　建设项目需要使用土地的，应当符合国土空间规划、土地利用年度计划和用途管制以及节约资源、保护生态环境的要求，
规定要求核对
-/
def check_a4b35057b5bb_29 : Rule := ⟨.provisions, "建设项目需要使用土地的，", "符合", "国土空间规划、土地利用年度计划和用途管制以及节约资源、保护生态环境的要求", []⟩
theorem rule_a4b35057b5bb_29 (e : Evidence) :
    review check_a4b35057b5bb_29 e = .unmet ↔ gap check_a4b35057b5bb_29 e :=
  gap_iff check_a4b35057b5bb_29 e
example : tests check_a4b35057b5bb_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五十一条（节选）　乡镇企业、乡镇村公共设施、公益事业、农村村民住宅等乡镇村建设，应当符合乡镇国土空间规划、村庄规划。
规划方案核对
-/
def check_a4b35057b5bb_51 : Rule := ⟨.planning, "乡镇企业、乡镇村公共设施、公益事业、农村村民住宅等乡镇村建设，", "符合", "乡镇国土空间规划、村庄规划", []⟩
theorem rule_a4b35057b5bb_51 (e : Evidence) :
    review check_a4b35057b5bb_51 e = .unmet ↔ gap check_a4b35057b5bb_51 e :=
  gap_iff check_a4b35057b5bb_51 e
example : tests check_a4b35057b5bb_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第六十三条（节选）　入库储备土地应当符合国土空间规划以及其他有关规定。
规定要求核对
-/
def check_a4b35057b5bb_63 : Rule := ⟨.provisions, "入库储备土地", "符合", "国土空间规划以及其他有关规定", []⟩
theorem rule_a4b35057b5bb_63 (e : Evidence) :
    review check_a4b35057b5bb_63 e = .unmet ↔ gap check_a4b35057b5bb_63 e :=
  gap_iff check_a4b35057b5bb_63 e
example : tests check_a4b35057b5bb_63 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第四条（节选）　地下空间规划应当符合城市总体规划的要求，
规划方案核对
-/
def check_d03b7849f840_4 : Rule := ⟨.planning, "地下空间规划", "符合", "城市总体规划的要求", []⟩
theorem rule_d03b7849f840_4 (e : Evidence) :
    review check_d03b7849f840_4 e = .unmet ↔ gap check_d03b7849f840_4 e :=
  gap_iff check_d03b7849f840_4 e
example : tests check_d03b7849f840_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第三十一条（节选）　地下建设项目的勘察、设计、施工，应当符合地下空间环境、安全和既有设施的运行、维护等方面的要求。
规定要求核对
-/
def check_d03b7849f840_31 : Rule := ⟨.provisions, "地下建设项目的勘察、设计、施工，", "符合", "地下空间环境、安全和既有设施的运行、维护等方面的要求", []⟩
theorem rule_d03b7849f840_31 (e : Evidence) :
    review check_d03b7849f840_31 e = .unmet ↔ gap check_d03b7849f840_31 e :=
  gap_iff check_d03b7849f840_31 e
example : tests check_d03b7849f840_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第三条（节选）　各类建设活动必须符合城乡规划，
规划方案核对
-/
def check_c2f1437f4504_3 : Rule := ⟨.planning, "各类建设活动", "符合", "城乡规划", []⟩
theorem rule_c2f1437f4504_3 (e : Evidence) :
    review check_c2f1437f4504_3 e = .unmet ↔ gap check_c2f1437f4504_3 e :=
  gap_iff check_c2f1437f4504_3 e
example : tests check_c2f1437f4504_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第三十三条（节选）　在建成区以外的区域进行集中成片开发建设活动，必须坚持统一规划、合理布局、因地制宜、综合开发、配套建设的原则。
并列原则核对
-/
def check_c2f1437f4504_33 : Rule := ⟨.principles, "在建成区以外的区域进行集中成片开发建设活动，", "坚持", "统一规划", ["合理布局", "因地制宜", "综合开发", "配套建设"]⟩
theorem rule_c2f1437f4504_33 (e : Evidence) :
    review check_c2f1437f4504_33 e = .unmet ↔ gap check_c2f1437f4504_33 e :=
  gap_iff check_c2f1437f4504_33 e
example : tests check_c2f1437f4504_33 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第三十四条（节选）　旧区改造应当遵循有利维护、合理利用、调整布局、逐步改善的原则，
并列原则核对
-/
def check_c2f1437f4504_34 : Rule := ⟨.principles, "旧区改造", "遵循", "有利维护", ["合理利用", "调整布局", "逐步改善"]⟩
theorem rule_c2f1437f4504_34 (e : Evidence) :
    review check_c2f1437f4504_34 e = .unmet ↔ gap check_c2f1437f4504_34 e :=
  gap_iff check_c2f1437f4504_34 e
example : tests check_c2f1437f4504_34 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第五十条（节选）　在本市行政区域内挖沙取土、围填水面、设置废渣和垃圾堆场等改变地形地貌的活动，应当符合城乡规划。
规划方案核对
-/
def check_c2f1437f4504_50 : Rule := ⟨.planning, "在本市行政区域内挖沙取土、围填水面、设置废渣和垃圾堆场等改变地形地貌的活动，", "符合", "城乡规划", []⟩
theorem rule_c2f1437f4504_50 (e : Evidence) :
    review check_c2f1437f4504_50 e = .unmet ↔ gap check_c2f1437f4504_50 e :=
  gap_iff check_c2f1437f4504_50 e
example : tests check_c2f1437f4504_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第五十条（节选）　城市供水企业的供水水质应当符合国家和本市的相关标准。
标准规范核对
-/
def check_bbd99c4fbf77_50 : Rule := ⟨.technical, "城市供水企业的供水水质", "符合", "国家和本市的相关标准", []⟩
theorem rule_bbd99c4fbf77_50 (e : Evidence) :
    review check_bbd99c4fbf77_50 e = .unmet ↔ gap check_bbd99c4fbf77_50 e :=
  gap_iff check_bbd99c4fbf77_50 e
example : tests check_bbd99c4fbf77_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第十六条（节选）　城市更新片区策划应当符合详细规划，
规划方案核对
-/
def check_b8083ba54a43_16 : Rule := ⟨.planning, "城市更新片区策划", "符合", "详细规划", []⟩
theorem rule_b8083ba54a43_16 (e : Evidence) :
    review check_b8083ba54a43_16 e = .unmet ↔ gap check_b8083ba54a43_16 e :=
  gap_iff check_b8083ba54a43_16 e
example : tests check_b8083ba54a43_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第九条（节选）　城市道路发展与建设应当坚持超前建设、协调发展、先地下后地上的原则。
并列原则核对
-/
def check_8bb03f697d33_9 : Rule := ⟨.principles, "城市道路发展与建设", "坚持", "超前建设", ["协调发展", "先地下后地上"]⟩
theorem rule_8bb03f697d33_9 (e : Evidence) :
    review check_8bb03f697d33_9 e = .unmet ↔ gap check_8bb03f697d33_9 e :=
  gap_iff check_8bb03f697d33_9 e
example : tests check_8bb03f697d33_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第十七条（节选）　城市道路养护维修工程质量必须符合有关技术标准。
标准规范核对
-/
def check_8bb03f697d33_17 : Rule := ⟨.technical, "城市道路养护维修工程质量", "符合", "有关技术标准", []⟩
theorem rule_8bb03f697d33_17 (e : Evidence) :
    review check_8bb03f697d33_17 e = .unmet ↔ gap check_8bb03f697d33_17 e :=
  gap_iff check_8bb03f697d33_17 e
example : tests check_8bb03f697d33_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第十三条（节选）　设置于道路上的窨井，其承载力和稳定性等应当符合国家有关规定的要求；
规定要求核对
-/
def check_4973dc53ebc4_13 : Rule := ⟨.provisions, "设置于道路上的窨井，其承载力和稳定性等", "符合", "国家有关规定的要求", []⟩
theorem rule_4973dc53ebc4_13 (e : Evidence) :
    review check_4973dc53ebc4_13 e = .unmet ↔ gap check_4973dc53ebc4_13 e :=
  gap_iff check_4973dc53ebc4_13 e
example : tests check_4973dc53ebc4_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第三条（节选）　促进基因和细胞产业发展，应当遵循科学规范、符合伦理、自主可控、包容审慎的原则。
并列原则核对
-/
def check_1b004e01d568_3 : Rule := ⟨.principles, "促进基因和细胞产业发展，", "遵循", "科学规范", ["符合伦理", "自主可控", "包容审慎"]⟩
theorem rule_1b004e01d568_3 (e : Evidence) :
    review check_1b004e01d568_3 e = .unmet ↔ gap check_1b004e01d568_3 e :=
  gap_iff check_1b004e01d568_3 e
example : tests check_1b004e01d568_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第三十六条（节选）　基因和细胞产品的生产应当符合国家关于药品、医疗器械生产质量管理的有关规定及相关附录的要求。
规定要求核对
-/
def check_1b004e01d568_36 : Rule := ⟨.provisions, "基因和细胞产品的生产", "符合", "国家关于药品、医疗器械生产质量管理的有关规定及相关附录的要求", []⟩
theorem rule_1b004e01d568_36 (e : Evidence) :
    review check_1b004e01d568_36 e = .unmet ↔ gap check_1b004e01d568_36 e :=
  gap_iff check_1b004e01d568_36 e
example : tests check_1b004e01d568_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第二十六条（节选）　向基本农田保护区提供的肥料和作为肥料的城市垃圾、污泥等，必须符合国家有关标准。
标准规范核对
-/
def check_b05ff8383ac8_26 : Rule := ⟨.technical, "向基本农田保护区提供的肥料和作为肥料的城市垃圾、污泥等，", "符合", "国家有关标准", []⟩
theorem rule_b05ff8383ac8_26 (e : Evidence) :
    review check_b05ff8383ac8_26 e = .unmet ↔ gap check_b05ff8383ac8_26 e :=
  gap_iff check_b05ff8383ac8_26 e
example : tests check_b05ff8383ac8_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第三十九条（节选）　在本市销售、行驶的机动车尾气排放应当符合本市排放标准。
标准规范核对
-/
def check_9a0d228dba15_39 : Rule := ⟨.technical, "在本市销售、行驶的机动车尾气排放", "符合", "本市排放标准", []⟩
theorem rule_9a0d228dba15_39 (e : Evidence) :
    review check_9a0d228dba15_39 e = .unmet ↔ gap check_9a0d228dba15_39 e :=
  gap_iff check_9a0d228dba15_39 e
example : tests check_9a0d228dba15_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第四十一条（节选）　在本市销售、使用的非道路移动机械，应当符合国家和本市规定的污染物排放标准。
标准规范核对
-/
def check_9a0d228dba15_41 : Rule := ⟨.technical, "在本市销售、使用的非道路移动机械，", "符合", "国家和本市规定的污染物排放标准", []⟩
theorem rule_9a0d228dba15_41 (e : Evidence) :
    review check_9a0d228dba15_41 e = .unmet ↔ gap check_9a0d228dba15_41 e :=
  gap_iff check_9a0d228dba15_41 e
example : tests check_9a0d228dba15_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第四十二条（节选）　机动车维修单位进行与机动车尾气排放有关的维修和保养应当符合国家和本市有关技术规范。
标准规范核对
-/
def check_9a0d228dba15_42 : Rule := ⟨.technical, "机动车维修单位进行与机动车尾气排放有关的维修和保养", "符合", "国家和本市有关技术规范", []⟩
theorem rule_9a0d228dba15_42 (e : Evidence) :
    review check_9a0d228dba15_42 e = .unmet ↔ gap check_9a0d228dba15_42 e :=
  gap_iff check_9a0d228dba15_42 e
example : tests check_9a0d228dba15_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第四十九条（节选）　在本市销售的机动车、非道路移动机械和船舶用燃料应当符合国家和本市规定的质量标准。
标准规范核对
-/
def check_9a0d228dba15_49 : Rule := ⟨.technical, "在本市销售的机动车、非道路移动机械和船舶用燃料", "符合", "国家和本市规定的质量标准", []⟩
theorem rule_9a0d228dba15_49 (e : Evidence) :
    review check_9a0d228dba15_49 e = .unmet ↔ gap check_9a0d228dba15_49 e :=
  gap_iff check_9a0d228dba15_49 e
example : tests check_9a0d228dba15_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第十六条（节选）　其他列入大运河文化遗产保护名录的大运河文化遗产，管理和保护要求应当符合国家和本市有关规定。
规定要求核对
-/
def check_3456a7933764_16 : Rule := ⟨.provisions, "其他列入大运河文化遗产保护名录的大运河文化遗产，管理和保护要求", "符合", "国家和本市有关规定", []⟩
theorem rule_3456a7933764_16 (e : Evidence) :
    review check_3456a7933764_16 e = .unmet ↔ gap check_3456a7933764_16 e :=
  gap_iff check_3456a7933764_16 e
example : tests check_3456a7933764_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第二十四条（节选）　大运河文化遗产传承利用应当坚持科学、适度、持续、合理的原则，
并列原则核对
-/
def check_3456a7933764_24 : Rule := ⟨.principles, "大运河文化遗产传承利用", "坚持", "科学", ["适度", "持续", "合理"]⟩
theorem rule_3456a7933764_24 (e : Evidence) :
    review check_3456a7933764_24 e = .unmet ↔ gap check_3456a7933764_24 e :=
  gap_iff check_3456a7933764_24 e
example : tests check_3456a7933764_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第三十九条（节选）　用人单位应当执行国家和本市有关规定，
规定要求核对
-/
def check_a245b9d067f2_39 : Rule := ⟨.provisions, "用人单位", "执行", "国家和本市有关规定", []⟩
theorem rule_a245b9d067f2_39 (e : Evidence) :
    review check_a245b9d067f2_39 e = .unmet ↔ gap check_a245b9d067f2_39 e :=
  gap_iff check_a245b9d067f2_39 e
example : tests check_a245b9d067f2_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第十条（节选）　幼儿园建设应当符合国家和本市规定的设计规范、建设标准和安全环保要求。
规定要求核对
-/
def check_14e681cbdce0_10 : Rule := ⟨.provisions, "幼儿园建设", "符合", "国家和本市规定的设计规范、建设标准和安全环保要求", []⟩
theorem rule_14e681cbdce0_10 (e : Evidence) :
    review check_14e681cbdce0_10 e = .unmet ↔ gap check_14e681cbdce0_10 e :=
  gap_iff check_14e681cbdce0_10 e
example : tests check_14e681cbdce0_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第十七条（节选）　幼儿园应当执行国家和本市卫生保健的有关规定，
规定要求核对
-/
def check_14e681cbdce0_17 : Rule := ⟨.provisions, "幼儿园", "执行", "国家和本市卫生保健的有关规定", []⟩
theorem rule_14e681cbdce0_17 (e : Evidence) :
    review check_14e681cbdce0_17 e = .unmet ↔ gap check_14e681cbdce0_17 e :=
  gap_iff check_14e681cbdce0_17 e
example : tests check_14e681cbdce0_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第三十六条（节选）　互联网宗教信息服务的内容应当符合有关法律、法规、规章和宗教事务管理的相关规定。
规定要求核对
-/
def check_8b3b780d39d7_36 : Rule := ⟨.provisions, "互联网宗教信息服务的内容", "符合", "有关法律、法规、规章和宗教事务管理的相关规定", []⟩
theorem rule_8b3b780d39d7_36 (e : Evidence) :
    review check_8b3b780d39d7_36 e = .unmet ↔ gap check_8b3b780d39d7_36 e :=
  gap_iff check_8b3b780d39d7_36 e
example : tests check_8b3b780d39d7_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第十七条（节选）　公益林建设必须遵守全面质量管理规定和技术规程，
标准规范核对
-/
def check_2e2c415bb730_17 : Rule := ⟨.technical, "公益林建设", "遵守", "全面质量管理规定和技术规程", []⟩
theorem rule_2e2c415bb730_17 (e : Evidence) :
    review check_2e2c415bb730_17 e = .unmet ↔ gap check_2e2c415bb730_17 e :=
  gap_iff check_2e2c415bb730_17 e
example : tests check_2e2c415bb730_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第十一条（节选）　水工程建设，应当符合水资源综合规划和专业规划。
规划方案核对
-/
def check_47bcc89184c6_11 : Rule := ⟨.planning, "水工程建设，", "符合", "水资源综合规划和专业规划", []⟩
theorem rule_47bcc89184c6_11 (e : Evidence) :
    review check_47bcc89184c6_11 e = .unmet ↔ gap check_47bcc89184c6_11 e :=
  gap_iff check_47bcc89184c6_11 e
example : tests check_47bcc89184c6_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第三十一条（节选）　在非城市供水河道、渠道、水库等水工程设施及水体从事旅游、航运、体育、餐饮、娱乐等经营性活动的，应当符合水功能区划和防洪、堤岸维护及管理的要求，
规定要求核对
-/
def check_47bcc89184c6_31 : Rule := ⟨.provisions, "在非城市供水河道、渠道、水库等水工程设施及水体从事旅游、航运、体育、餐饮、娱乐等经营性活动的，", "符合", "水功能区划和防洪、堤岸维护及管理的要求", []⟩
theorem rule_47bcc89184c6_31 (e : Evidence) :
    review check_47bcc89184c6_31 e = .unmet ↔ gap check_47bcc89184c6_31 e :=
  gap_iff check_47bcc89184c6_31 e
example : tests check_47bcc89184c6_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第十三条（节选）　被聘请的相关专业人员参与审计活动，应当执行审计法律、法规和规章，
规定要求核对
-/
def check_6a4c89ac941f_13 : Rule := ⟨.provisions, "被聘请的相关专业人员参与审计活动，", "执行", "审计法律、法规和规章", []⟩
theorem rule_6a4c89ac941f_13 (e : Evidence) :
    review check_6a4c89ac941f_13 e = .unmet ↔ gap check_6a4c89ac941f_13 e :=
  gap_iff check_6a4c89ac941f_13 e
example : tests check_6a4c89ac941f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第三条（节选）　本市发展客运公共交通应当遵循方便群众、综合衔接、绿色发展、因地制宜的原则，
并列原则核对
-/
def check_1c2db3962bd1_3 : Rule := ⟨.principles, "本市发展客运公共交通", "遵循", "方便群众", ["综合衔接", "绿色发展", "因地制宜"]⟩
theorem rule_1c2db3962bd1_3 (e : Evidence) :
    review check_1c2db3962bd1_3 e = .unmet ↔ gap check_1c2db3962bd1_3 e :=
  gap_iff check_1c2db3962bd1_3 e
example : tests check_1c2db3962bd1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第三条（节选）　客运出租汽车行业应当遵循统筹规划、统一管理、公平竞争、稳步发展的原则。
并列原则核对
-/
def check_1dfc1a041c05_3 : Rule := ⟨.principles, "客运出租汽车行业", "遵循", "统筹规划", ["统一管理", "公平竞争", "稳步发展"]⟩
theorem rule_1dfc1a041c05_3 (e : Evidence) :
    review check_1dfc1a041c05_3 e = .unmet ↔ gap check_1dfc1a041c05_3 e :=
  gap_iff check_1dfc1a041c05_3 e
example : tests check_1dfc1a041c05_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第十八条（节选）　客运出租汽车经营企业和客运出租汽车服务管理组织对驾驶员收费，应当执行国家和本市的有关规定，
规定要求核对
-/
def check_1dfc1a041c05_18 : Rule := ⟨.provisions, "客运出租汽车经营企业和客运出租汽车服务管理组织对驾驶员收费，", "执行", "国家和本市的有关规定", []⟩
theorem rule_1dfc1a041c05_18 (e : Evidence) :
    review check_1dfc1a041c05_18 e = .unmet ↔ gap check_1dfc1a041c05_18 e :=
  gap_iff check_1dfc1a041c05_18 e
example : tests check_1dfc1a041c05_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第五条（节选）　家庭教育应当坚持政府推动、家庭尽责、学校指导、社会协同的原则。
并列原则核对
-/
def check_c3fd5a83cc88_5 : Rule := ⟨.principles, "家庭教育", "坚持", "政府推动", ["家庭尽责", "学校指导", "社会协同"]⟩
theorem rule_c3fd5a83cc88_5 (e : Evidence) :
    review check_c3fd5a83cc88_5 e = .unmet ↔ gap check_c3fd5a83cc88_5 e :=
  gap_iff check_c3fd5a83cc88_5 e
example : tests check_c3fd5a83cc88_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第二十六条（节选）　设置户外广告和招牌设施应当符合国家和本市有关规定和标准，
标准规范核对
-/
def check_d33e5e249ba3_26 : Rule := ⟨.technical, "设置户外广告和招牌设施", "符合", "国家和本市有关规定和标准", []⟩
theorem rule_d33e5e249ba3_26 (e : Evidence) :
    review check_d33e5e249ba3_26 e = .unmet ↔ gap check_d33e5e249ba3_26 e :=
  gap_iff check_d33e5e249ba3_26 e
example : tests check_d33e5e249ba3_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第四十二条（节选）　生活垃圾的源头减量、投放、收集、运输、处理、资源化利用等活动应当遵守国家和本市有关规定。
规定要求核对
-/
def check_d33e5e249ba3_42 : Rule := ⟨.provisions, "生活垃圾的源头减量、投放、收集、运输、处理、资源化利用等活动", "遵守", "国家和本市有关规定", []⟩
theorem rule_d33e5e249ba3_42 (e : Evidence) :
    review check_d33e5e249ba3_42 e = .unmet ↔ gap check_d33e5e249ba3_42 e :=
  gap_iff check_d33e5e249ba3_42 e
example : tests check_d33e5e249ba3_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三条（节选）　本市平安建设工作应当坚持党的领导、人民至上、安全发展、统筹推进、主动创安、科学治理的原则，
并列原则核对
-/
def check_28bde0b0a6f8_3 : Rule := ⟨.principles, "本市平安建设工作", "坚持", "党的领导", ["人民至上", "安全发展", "统筹推进", "主动创安", "科学治理"]⟩
theorem rule_28bde0b0a6f8_3 (e : Evidence) :
    review check_28bde0b0a6f8_3 e = .unmet ↔ gap check_28bde0b0a6f8_3 e :=
  gap_iff check_28bde0b0a6f8_3 e
example : tests check_28bde0b0a6f8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第四条（节选）　建筑市场管理应当遵循统一、开放、有序的原则，
并列原则核对
-/
def check_11269947277d_4 : Rule := ⟨.principles, "建筑市场管理", "遵循", "统一", ["开放", "有序"]⟩
theorem rule_11269947277d_4 (e : Evidence) :
    review check_11269947277d_4 e = .unmet ↔ gap check_11269947277d_4 e :=
  gap_iff check_11269947277d_4 e
example : tests check_11269947277d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二十条（节选）　建设工程质量检测机构、建筑能效测评机构对建设工程进行节能检测、检验，应当执行建筑节能标准，
标准规范核对
-/
def check_733c1a1fa6bb_20 : Rule := ⟨.technical, "建设工程质量检测机构、建筑能效测评机构对建设工程进行节能检测、检验，", "执行", "建筑节能标准", []⟩
theorem rule_733c1a1fa6bb_20 (e : Evidence) :
    review check_733c1a1fa6bb_20 e = .unmet ↔ gap check_733c1a1fa6bb_20 e :=
  gap_iff check_733c1a1fa6bb_20 e
example : tests check_733c1a1fa6bb_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二十八条（节选）　绿色建筑项目的建设、勘察、设计、施工、工程监理、施工图审查等单位应当执行绿色建筑相关标准，
标准规范核对
-/
def check_733c1a1fa6bb_28 : Rule := ⟨.technical, "绿色建筑项目的建设、勘察、设计、施工、工程监理、施工图审查等单位", "执行", "绿色建筑相关标准", []⟩
theorem rule_733c1a1fa6bb_28 (e : Evidence) :
    review check_733c1a1fa6bb_28 e = .unmet ↔ gap check_733c1a1fa6bb_28 e :=
  gap_iff check_733c1a1fa6bb_28 e
example : tests check_733c1a1fa6bb_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二十九条（节选）　施工图审查机构对绿色建筑项目的勘察成果文件、施工图设计文件进行审查时，应当执行绿色建筑相关标准，
标准规范核对
-/
def check_733c1a1fa6bb_29 : Rule := ⟨.technical, "施工图审查机构对绿色建筑项目的勘察成果文件、施工图设计文件进行审查时，", "执行", "绿色建筑相关标准", []⟩
theorem rule_733c1a1fa6bb_29 (e : Evidence) :
    review check_733c1a1fa6bb_29 e = .unmet ↔ gap check_733c1a1fa6bb_29 e :=
  gap_iff check_733c1a1fa6bb_29 e
example : tests check_733c1a1fa6bb_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第三十五条（节选）　实施建筑节能改造，应当符合建筑节能标准，
标准规范核对
-/
def check_733c1a1fa6bb_35 : Rule := ⟨.technical, "实施建筑节能改造，", "符合", "建筑节能标准", []⟩
theorem rule_733c1a1fa6bb_35 (e : Evidence) :
    review check_733c1a1fa6bb_35 e = .unmet ↔ gap check_733c1a1fa6bb_35 e :=
  gap_iff check_733c1a1fa6bb_35 e
example : tests check_733c1a1fa6bb_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第九条（节选）　设计文件的编制应当符合国家和本市相关规定，
规定要求核对
-/
def check_300eb0c46c61_9 : Rule := ⟨.provisions, "设计文件的编制", "符合", "国家和本市相关规定", []⟩
theorem rule_300eb0c46c61_9 (e : Evidence) :
    review check_300eb0c46c61_9 e = .unmet ↔ gap check_300eb0c46c61_9 e :=
  gap_iff check_300eb0c46c61_9 e
example : tests check_300eb0c46c61_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第十九条（节选）　志愿服务组织与境外组织合作开展志愿服务活动，应当遵守国家有关规定，
规定要求核对
-/
def check_b53dc4842997_19 : Rule := ⟨.provisions, "志愿服务组织与境外组织合作开展志愿服务活动，", "遵守", "国家有关规定", []⟩
theorem rule_b53dc4842997_19 (e : Evidence) :
    review check_b53dc4842997_19 e = .unmet ↔ gap check_b53dc4842997_19 e :=
  gap_iff check_b53dc4842997_19 e
example : tests check_b53dc4842997_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第三十一条（节选）　市级政府投资项目建设应当坚持概算控制预算、预算控制决算的原则，
并列原则核对
-/
def check_b1a2fea0e82d_31 : Rule := ⟨.principles, "市级政府投资项目建设", "坚持", "概算控制预算", ["预算控制决算"]⟩
theorem rule_b1a2fea0e82d_31 (e : Evidence) :
    review check_b1a2fea0e82d_31 e = .unmet ↔ gap check_b1a2fea0e82d_31 e :=
  gap_iff check_b1a2fea0e82d_31 e
example : tests check_b1a2fea0e82d_31 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第四十条（节选）　核定为文物保护单位的历史风貌建筑，其保护和修缮工作，应当遵守国家文物保护法律、法规和本市有关法规规定。
规定要求核对
-/
def check_1168d93fa383_40 : Rule := ⟨.provisions, "核定为文物保护单位的历史风貌建筑，其保护和修缮工作，", "遵守", "国家文物保护法律、法规和本市有关法规规定", []⟩
theorem rule_1168d93fa383_40 (e : Evidence) :
    review check_1168d93fa383_40 e = .unmet ↔ gap check_1168d93fa383_40 e :=
  gap_iff check_1168d93fa383_40 e
example : tests check_1168d93fa383_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二十二条（节选）　旅游资源开发应当遵守法律、法规规定，
规定要求核对
-/
def check_5945dc7423fb_22 : Rule := ⟨.provisions, "旅游资源开发", "遵守", "法律、法规规定", []⟩
theorem rule_5945dc7423fb_22 (e : Evidence) :
    review check_5945dc7423fb_22 e = .unmet ↔ gap check_5945dc7423fb_22 e :=
  gap_iff check_5945dc7423fb_22 e
example : tests check_5945dc7423fb_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第五十八条（节选）　向未成年人提供服务的，在使用时段、时长、功能和内容等方面应当符合国家有关规定和标准，
标准规范核对
-/
def check_e3984df81cb9_58 : Rule := ⟨.technical, "向未成年人提供服务的，在使用时段、时长、功能和内容等方面", "符合", "国家有关规定和标准", []⟩
theorem rule_e3984df81cb9_58 (e : Evidence) :
    review check_e3984df81cb9_58 e = .unmet ↔ gap check_e3984df81cb9_58 e :=
  gap_iff check_e3984df81cb9_58 e
example : tests check_e3984df81cb9_58 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第三十六条（节选）　公布档案应当遵守有关法律、行政法规的规定，
规定要求核对
-/
def check_a01d2347a516_36 : Rule := ⟨.provisions, "公布档案", "遵守", "有关法律、行政法规的规定", []⟩
theorem rule_a01d2347a516_36 (e : Evidence) :
    review check_a01d2347a516_36 e = .unmet ↔ gap check_a01d2347a516_36 e :=
  gap_iff check_a01d2347a516_36 e
example : tests check_a01d2347a516_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，应当符合有关管理规定和技术规范，
标准规范核对
-/
def check_a01d2347a516_42 : Rule := ⟨.technical, "档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，", "符合", "有关管理规定和技术规范", []⟩
theorem rule_a01d2347a516_42 (e : Evidence) :
    review check_a01d2347a516_42 e = .unmet ↔ gap check_a01d2347a516_42 e :=
  gap_iff check_a01d2347a516_42 e
example : tests check_a01d2347a516_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第十二条（节选）　公办学校参与举办民办学校，应当符合法律、法规的规定。
规定要求核对
-/
def check_34d0618c519f_12 : Rule := ⟨.provisions, "公办学校参与举办民办学校，", "符合", "法律、法规的规定", []⟩
theorem rule_34d0618c519f_12 (e : Evidence) :
    review check_34d0618c519f_12 e = .unmet ↔ gap check_34d0618c519f_12 e :=
  gap_iff check_34d0618c519f_12 e
example : tests check_34d0618c519f_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第二十八条（节选）　民办学校刻制外文印章应当符合国家有关规定。
规定要求核对
-/
def check_34d0618c519f_28 : Rule := ⟨.provisions, "民办学校刻制外文印章", "符合", "国家有关规定", []⟩
theorem rule_34d0618c519f_28 (e : Evidence) :
    review check_34d0618c519f_28 e = .unmet ↔ gap check_34d0618c519f_28 e :=
  gap_iff check_34d0618c519f_28 e
example : tests check_34d0618c519f_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第十二条（节选）　气候资源探测应当执行国家规定的有关技术标准、规范和规程，
标准规范核对
-/
def check_b1d0296d60e2_12 : Rule := ⟨.technical, "气候资源探测", "执行", "国家规定的有关技术标准、规范和规程", []⟩
theorem rule_b1d0296d60e2_12 (e : Evidence) :
    review check_b1d0296d60e2_12 e = .unmet ↔ gap check_b1d0296d60e2_12 e :=
  gap_iff check_b1d0296d60e2_12 e
example : tests check_b1d0296d60e2_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第十五条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
规定要求核对
-/
def check_33053375771f_15 : Rule := ⟨.provisions, "各类建（构）筑物、场所和设施安装雷电防护装置", "符合", "国家有关防雷标准的规定", []⟩
theorem rule_33053375771f_15 (e : Evidence) :
    review check_33053375771f_15 e = .unmet ↔ gap check_33053375771f_15 e :=
  gap_iff check_33053375771f_15 e
example : tests check_33053375771f_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第十八条（节选）　在永定河流域建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，应当符合防洪标准、岸线规划和其他技术要求，
标准规范核对
-/
def check_1565e1b7abde_18 : Rule := ⟨.technical, "在永定河流域建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，", "符合", "防洪标准、岸线规划和其他技术要求", []⟩
theorem rule_1565e1b7abde_18 (e : Evidence) :
    review check_1565e1b7abde_18 e = .unmet ↔ gap check_1565e1b7abde_18 e :=
  gap_iff check_1565e1b7abde_18 e
example : tests check_1565e1b7abde_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第九条（节选）　河道整治与建设选用的材料应当符合国家标准。
标准规范核对
-/
def check_f3f9cd133403_9 : Rule := ⟨.technical, "河道整治与建设选用的材料", "符合", "国家标准", []⟩
theorem rule_f3f9cd133403_9 (e : Evidence) :
    review check_f3f9cd133403_9 e = .unmet ↔ gap check_f3f9cd133403_9 e :=
  gap_iff check_f3f9cd133403_9 e
example : tests check_f3f9cd133403_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第十七条（节选）　开展自然资源、住房建设、水利、能源、交通、通信、资源开发和其他领域的测绘活动，应当符合国家、行业和本市有关规定和技术规范。
标准规范核对
-/
def check_fdd73ddfb5d6_17 : Rule := ⟨.technical, "开展自然资源、住房建设、水利、能源、交通、通信、资源开发和其他领域的测绘活动，", "符合", "国家、行业和本市有关规定和技术规范", []⟩
theorem rule_fdd73ddfb5d6_17 (e : Evidence) :
    review check_fdd73ddfb5d6_17 e = .unmet ↔ gap check_fdd73ddfb5d6_17 e :=
  gap_iff check_fdd73ddfb5d6_17 e
example : tests check_fdd73ddfb5d6_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第三十条（节选）　编制、出版、展示、登载及更新地图和提供互联网地图服务应当遵守国家有关地图编制标准、地图内容表示、地图审核的规定。
规定要求核对
-/
def check_fdd73ddfb5d6_30 : Rule := ⟨.provisions, "编制、出版、展示、登载及更新地图和提供互联网地图服务", "遵守", "国家有关地图编制标准、地图内容表示、地图审核的规定", []⟩
theorem rule_fdd73ddfb5d6_30 (e : Evidence) :
    review check_fdd73ddfb5d6_30 e = .unmet ↔ gap check_fdd73ddfb5d6_30 e :=
  gap_iff check_fdd73ddfb5d6_30 e
example : tests check_fdd73ddfb5d6_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第四条（节选）　海域使用必须符合国家和本市国土空间规划，
规划方案核对
-/
def check_8d1b01266d62_4 : Rule := ⟨.planning, "海域使用", "符合", "国家和本市国土空间规划", []⟩
theorem rule_8d1b01266d62_4 (e : Evidence) :
    review check_8d1b01266d62_4 e = .unmet ↔ gap check_8d1b01266d62_4 e :=
  gap_iff check_8d1b01266d62_4 e
example : tests check_8d1b01266d62_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第十六条（节选）　经营者拟订合同格式条款，应当符合《中华人民共和国合同法》的有关规定，
规定要求核对
-/
def check_25aa9dd86caf_16 : Rule := ⟨.provisions, "经营者拟订合同格式条款，", "符合", "《中华人民共和国合同法》的有关规定", []⟩
theorem rule_25aa9dd86caf_16 (e : Evidence) :
    review check_25aa9dd86caf_16 e = .unmet ↔ gap check_25aa9dd86caf_16 e :=
  gap_iff check_25aa9dd86caf_16 e
example : tests check_25aa9dd86caf_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第十九条（节选）　渔业主管部门对船网工具控制指标和捕捞限额指标的分配应当遵循公开、公正、公平的原则，
并列原则核对
-/
def check_d30e0f7c973c_19 : Rule := ⟨.principles, "渔业主管部门对船网工具控制指标和捕捞限额指标的分配", "遵循", "公开", ["公正", "公平"]⟩
theorem rule_d30e0f7c973c_19 (e : Evidence) :
    review check_d30e0f7c973c_19 e = .unmet ↔ gap check_d30e0f7c973c_19 e :=
  gap_iff check_d30e0f7c973c_19 e
example : tests check_d30e0f7c973c_19 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第十四条（节选）　燃气设施建设工程的勘察、设计、施工、监理，应当遵守有关法律、法规规定，
规定要求核对
-/
def check_df29656f29ec_14 : Rule := ⟨.provisions, "燃气设施建设工程的勘察、设计、施工、监理，", "遵守", "有关法律、法规规定", []⟩
theorem rule_df29656f29ec_14 (e : Evidence) :
    review check_df29656f29ec_14 e = .unmet ↔ gap check_df29656f29ec_14 e :=
  gap_iff check_df29656f29ec_14 e
example : tests check_df29656f29ec_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第二十四条（节选）　燃气价格以及相关服务收费项目和标准的制定、调整，应当遵守价格法律、法规的有关规定。
规定要求核对
-/
def check_df29656f29ec_24 : Rule := ⟨.provisions, "燃气价格以及相关服务收费项目和标准的制定、调整，", "遵守", "价格法律、法规的有关规定", []⟩
theorem rule_df29656f29ec_24 (e : Evidence) :
    review check_df29656f29ec_24 e = .unmet ↔ gap check_df29656f29ec_24 e :=
  gap_iff check_df29656f29ec_24 e
example : tests check_df29656f29ec_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第四十二条（节选）　改动方案应当符合燃气发展规划，
规划方案核对
-/
def check_df29656f29ec_42 : Rule := ⟨.planning, "改动方案", "符合", "燃气发展规划", []⟩
theorem rule_df29656f29ec_42 (e : Evidence) :
    review check_df29656f29ec_42 e = .unmet ↔ gap check_df29656f29ec_42 e :=
  gap_iff check_df29656f29ec_42 e
example : tests check_df29656f29ec_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第四条（节选）　物业管理应当遵循公开公平、诚实信用、市场竞争、服务规范的原则。
并列原则核对
-/
def check_d020bc3e5b24_4 : Rule := ⟨.principles, "物业管理", "遵循", "公开公平", ["诚实信用", "市场竞争", "服务规范"]⟩
theorem rule_d020bc3e5b24_4 (e : Evidence) :
    review check_d020bc3e5b24_4 e = .unmet ↔ gap check_d020bc3e5b24_4 e :=
  gap_iff check_d020bc3e5b24_4 e
example : tests check_d020bc3e5b24_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第四十七条（节选）　业主和物业使用人使用物业，应当遵守法律、法规和规章的规定，
规定要求核对
-/
def check_d020bc3e5b24_47 : Rule := ⟨.provisions, "业主和物业使用人使用物业，", "遵守", "法律、法规和规章的规定", []⟩
theorem rule_d020bc3e5b24_47 (e : Evidence) :
    review check_d020bc3e5b24_47 e = .unmet ↔ gap check_d020bc3e5b24_47 e :=
  gap_iff check_d020bc3e5b24_47 e
example : tests check_d020bc3e5b24_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第十一条（节选）　特种设备生产、经营、使用单位是特种设备安全的责任主体，应当遵守有关法律、法规、规章、安全技术规范及标准，
标准规范核对
-/
def check_d171608ee244_11 : Rule := ⟨.technical, "特种设备生产、经营、使用单位是特种设备安全的责任主体，", "遵守", "有关法律、法规、规章、安全技术规范及标准", []⟩
theorem rule_d171608ee244_11 (e : Evidence) :
    review check_d171608ee244_11 e = .unmet ↔ gap check_d171608ee244_11 e :=
  gap_iff check_d171608ee244_11 e
example : tests check_d171608ee244_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第十六条（节选）　畜禽养殖场、养殖小区的污水排放和废弃物处理，应当符合国家和本市规定的标准。
标准规范核对
-/
def check_51f6bbf57ecc_16 : Rule := ⟨.technical, "畜禽养殖场、养殖小区的污水排放和废弃物处理，", "符合", "国家和本市规定的标准", []⟩
theorem rule_51f6bbf57ecc_16 (e : Evidence) :
    review check_51f6bbf57ecc_16 e = .unmet ↔ gap check_51f6bbf57ecc_16 e :=
  gap_iff check_51f6bbf57ecc_16 e
example : tests check_51f6bbf57ecc_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第三条（节选）　本市知识产权保护应当遵循全面保护、严格保护、平等保护、依法保护的原则，
并列原则核对
-/
def check_9845eba9a994_3 : Rule := ⟨.principles, "本市知识产权保护", "遵循", "全面保护", ["严格保护", "平等保护", "依法保护"]⟩
theorem rule_9845eba9a994_3 (e : Evidence) :
    review check_9845eba9a994_3 e = .unmet ↔ gap check_9845eba9a994_3 e :=
  gap_iff check_9845eba9a994_3 e
example : tests check_9845eba9a994_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第九条（节选）　矿产资源勘查应当执行国家统一的区块登记管理制度。
规定要求核对
-/
def check_f9fb3963a707_9 : Rule := ⟨.provisions, "矿产资源勘查", "执行", "国家统一的区块登记管理制度", []⟩
theorem rule_f9fb3963a707_9 (e : Evidence) :
    review check_f9fb3963a707_9 e = .unmet ↔ gap check_f9fb3963a707_9 e :=
  gap_iff check_f9fb3963a707_9 e
example : tests check_f9fb3963a707_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第四条（节选）　社会信用信息的采集、归集、应用和相关管理活动，应当遵循合法、正当、必要、客观、安全的原则，
并列原则核对
-/
def check_3f085cebdfae_4 : Rule := ⟨.principles, "社会信用信息的采集、归集、应用和相关管理活动，", "遵循", "合法", ["正当", "必要", "客观", "安全"]⟩
theorem rule_3f085cebdfae_4 (e : Evidence) :
    review check_3f085cebdfae_4 e = .unmet ↔ gap check_3f085cebdfae_4 e :=
  gap_iff check_3f085cebdfae_4 e
example : tests check_3f085cebdfae_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二十七条（节选）　国有企业研究开发经费的投入比例，应当符合国家和本市的有关规定，
规定要求核对
-/
def check_31d3ab42cd18_27 : Rule := ⟨.provisions, "国有企业研究开发经费的投入比例，", "符合", "国家和本市的有关规定", []⟩
theorem rule_31d3ab42cd18_27 (e : Evidence) :
    review check_31d3ab42cd18_27 e = .unmet ↔ gap check_31d3ab42cd18_27 e :=
  gap_iff check_31d3ab42cd18_27 e
example : tests check_31d3ab42cd18_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第二十一条（节选）　绿化工程的规划设计、施工和监理，应当符合国家和本市有关标准、规范。
规定要求核对
-/
def check_99faa2112e8c_21 : Rule := ⟨.provisions, "绿化工程的规划设计、施工和监理，", "符合", "国家和本市有关标准、规范", []⟩
theorem rule_99faa2112e8c_21 (e : Evidence) :
    review check_99faa2112e8c_21 e = .unmet ↔ gap check_99faa2112e8c_21 e :=
  gap_iff check_99faa2112e8c_21 e
example : tests check_99faa2112e8c_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第三十条（节选）　郊野公园建设应当遵循大绿、生态、自然、野趣的原则，
并列原则核对
-/
def check_99faa2112e8c_30 : Rule := ⟨.principles, "郊野公园建设", "遵循", "大绿", ["生态", "自然", "野趣"]⟩
theorem rule_99faa2112e8c_30 (e : Evidence) :
    review check_99faa2112e8c_30 e = .unmet ↔ gap check_99faa2112e8c_30 e :=
  gap_iff check_99faa2112e8c_30 e
example : tests check_99faa2112e8c_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第二十三条（节选）　网络数据处理者向境外提供数据的，应当遵守法律、法规的规定，
规定要求核对
-/
def check_b60a6dd5fd31_23 : Rule := ⟨.provisions, "网络数据处理者向境外提供数据的，", "遵守", "法律、法规的规定", []⟩
theorem rule_b60a6dd5fd31_23 (e : Evidence) :
    review check_b60a6dd5fd31_23 e = .unmet ↔ gap check_b60a6dd5fd31_23 e :=
  gap_iff check_b60a6dd5fd31_23 e
example : tests check_b60a6dd5fd31_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第十九条（节选）　生产过程中耗能高的产品的生产单位，应当执行国家和本市的单位产品能耗限额标准。
标准规范核对
-/
def check_bd5974a5473a_19 : Rule := ⟨.technical, "生产过程中耗能高的产品的生产单位，", "执行", "国家和本市的单位产品能耗限额标准", []⟩
theorem rule_bd5974a5473a_19 (e : Evidence) :
    review check_bd5974a5473a_19 e = .unmet ↔ gap check_bd5974a5473a_19 e :=
  gap_iff check_bd5974a5473a_19 e
example : tests check_bd5974a5473a_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第三十六条（节选）　新建建筑、既有建筑节能改造应当执行民用建筑节能标准。
标准规范核对
-/
def check_bd5974a5473a_36 : Rule := ⟨.technical, "新建建筑、既有建筑节能改造", "执行", "民用建筑节能标准", []⟩
theorem rule_bd5974a5473a_36 (e : Evidence) :
    review check_bd5974a5473a_36 e = .unmet ↔ gap check_bd5974a5473a_36 e :=
  gap_iff check_bd5974a5473a_36 e
example : tests check_bd5974a5473a_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第八条（节选）　新建、改建、扩建轨道交通工程的规划、设计应当符合相关标准和技术规范，
标准规范核对
-/
def check_c1d7edb43805_8 : Rule := ⟨.technical, "新建、改建、扩建轨道交通工程的规划、设计", "符合", "相关标准和技术规范", []⟩
theorem rule_c1d7edb43805_8 (e : Evidence) :
    review check_c1d7edb43805_8 e = .unmet ↔ gap check_c1d7edb43805_8 e :=
  gap_iff check_c1d7edb43805_8 e
example : tests check_c1d7edb43805_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第二条（节选）　在本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守国家道路交通安全法律、法规和本规定。
规定要求核对
-/
def check_a97898b6f428_2 : Rule := ⟨.provisions, "在本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", "遵守", "国家道路交通安全法律、法规和本规定", []⟩
theorem rule_a97898b6f428_2 (e : Evidence) :
    review check_a97898b6f428_2 e = .unmet ↔ gap check_a97898b6f428_2 e :=
  gap_iff check_a97898b6f428_2 e
example : tests check_a97898b6f428_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第三十三条（节选）　本市生产、销售的电动自行车、残疾人机动轮椅车应当符合国家标准。
标准规范核对
-/
def check_a97898b6f428_33 : Rule := ⟨.technical, "本市生产、销售的电动自行车、残疾人机动轮椅车", "符合", "国家标准", []⟩
theorem rule_a97898b6f428_33 (e : Evidence) :
    review check_a97898b6f428_33 e = .unmet ↔ gap check_a97898b6f428_33 e :=
  gap_iff check_a97898b6f428_33 e
example : tests check_a97898b6f428_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第四十九条（节选）　道路交通事故处理，应当遵循合法、公正、公开、便民、效率的原则。
并列原则核对
-/
def check_a97898b6f428_49 : Rule := ⟨.principles, "道路交通事故处理，", "遵循", "合法", ["公正", "公开", "便民", "效率"]⟩
theorem rule_a97898b6f428_49 (e : Evidence) :
    review check_a97898b6f428_49 e = .unmet ↔ gap check_a97898b6f428_49 e :=
  gap_iff check_a97898b6f428_49 e
example : tests check_a97898b6f428_49 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第二十九条（节选）　从事网络平台道路货物运输经营，应当遵守国家和本市有关规定，
规定要求核对
-/
def check_b31ded5f9ff3_29 : Rule := ⟨.provisions, "从事网络平台道路货物运输经营，", "遵守", "国家和本市有关规定", []⟩
theorem rule_b31ded5f9ff3_29 (e : Evidence) :
    review check_b31ded5f9ff3_29 e = .unmet ↔ gap check_b31ded5f9ff3_29 e :=
  gap_iff check_b31ded5f9ff3_29 e
example : tests check_b31ded5f9ff3_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第八条（节选）　城市排水规划应当符合全市除涝规划和水污染防治规划。
规划方案核对
-/
def check_9a1738c56eb8_8 : Rule := ⟨.planning, "城市排水规划", "符合", "全市除涝规划和水污染防治规划", []⟩
theorem rule_9a1738c56eb8_8 (e : Evidence) :
    review check_9a1738c56eb8_8 e = .unmet ↔ gap check_9a1738c56eb8_8 e :=
  gap_iff check_9a1738c56eb8_8 e
example : tests check_9a1738c56eb8_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第九条（节选）　建设防洪抗旱工程设施，应当符合全市防洪规划和水资源综合规划。
规划方案核对
-/
def check_9a1738c56eb8_9 : Rule := ⟨.planning, "建设防洪抗旱工程设施，", "符合", "全市防洪规划和水资源综合规划", []⟩
theorem rule_9a1738c56eb8_9 (e : Evidence) :
    review check_9a1738c56eb8_9 e = .unmet ↔ gap check_9a1738c56eb8_9 e :=
  gap_iff check_9a1738c56eb8_9 e
example : tests check_9a1738c56eb8_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三条（节选）　院前医疗急救服务是公益性事业，应当坚持政府主导、资源共享、安全高效的原则。
并列原则核对
-/
def check_846e66bfed8a_3 : Rule := ⟨.principles, "院前医疗急救服务是公益性事业，", "坚持", "政府主导", ["资源共享", "安全高效"]⟩
theorem rule_846e66bfed8a_3 (e : Evidence) :
    review check_846e66bfed8a_3 e = .unmet ↔ gap check_846e66bfed8a_3 e :=
  gap_iff check_846e66bfed8a_3 e
example : tests check_846e66bfed8a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第十三条（节选）　救护车应当符合国家卫生行业标准。
标准规范核对
-/
def check_846e66bfed8a_13 : Rule := ⟨.technical, "救护车", "符合", "国家卫生行业标准", []⟩
theorem rule_846e66bfed8a_13 (e : Evidence) :
    review check_846e66bfed8a_13 e = .unmet ↔ gap check_846e66bfed8a_13 e :=
  gap_iff check_846e66bfed8a_13 e
example : tests check_846e66bfed8a_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第十六条（节选）　评审工作应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_15cc1f10c5cf_16 : Rule := ⟨.principles, "评审工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_15cc1f10c5cf_16 (e : Evidence) :
    review check_15cc1f10c5cf_16 e = .unmet ↔ gap check_15cc1f10c5cf_16 e :=
  gap_iff check_15cc1f10c5cf_16 e
example : tests check_15cc1f10c5cf_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第九条（节选）　未成年人应当遵守法律法规及社会公共道德规范，
规定要求核对
-/
def check_7748fcb17c58_9 : Rule := ⟨.provisions, "未成年人", "遵守", "法律法规及社会公共道德规范", []⟩
theorem rule_7748fcb17c58_9 (e : Evidence) :
    review check_7748fcb17c58_9 e = .unmet ↔ gap check_7748fcb17c58_9 e :=
  gap_iff check_7748fcb17c58_9 e
example : tests check_7748fcb17c58_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第二十一条（节选）　生产食品相关产品应当符合法律、法规、规章和食品安全标准。
标准规范核对
-/
def check_19272fb95564_21 : Rule := ⟨.technical, "生产食品相关产品", "符合", "法律、法规、规章和食品安全标准", []⟩
theorem rule_19272fb95564_21 (e : Evidence) :
    review check_19272fb95564_21 e = .unmet ↔ gap check_19272fb95564_21 e :=
  gap_iff check_19272fb95564_21 e
example : tests check_19272fb95564_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第四十四条（节选）　学校食堂采购食品及原料应当遵循安全、健康、符合营养需要的原则，
并列原则核对
-/
def check_19272fb95564_44 : Rule := ⟨.principles, "学校食堂采购食品及原料", "遵循", "安全", ["健康", "符合营养需要"]⟩
theorem rule_19272fb95564_44 (e : Evidence) :
    review check_19272fb95564_44 e = .unmet ↔ gap check_19272fb95564_44 e :=
  gap_iff check_19272fb95564_44 e
example : tests check_19272fb95564_44 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第九条（节选）　港口工程建设应当符合法律、法规、规章、技术标准和港口总体规划。
规划方案核对
-/
def check_82fe368a224f_9 : Rule := ⟨.planning, "港口工程建设", "符合", "法律、法规、规章、技术标准和港口总体规划", []⟩
theorem rule_82fe368a224f_9 (e : Evidence) :
    review check_82fe368a224f_9 e = .unmet ↔ gap check_82fe368a224f_9 e :=
  gap_iff check_82fe368a224f_9 e
example : tests check_82fe368a224f_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第十五条（节选）　港口经营人、港口理货业务经营人以及从事船舶港口服务、港口设施设备和机械租赁维修的经营人从事港口经营和理货等业务，应当遵守有关法律、法规、规章以及相关服务标准和规范的规定，
规定要求核对
-/
def check_82fe368a224f_15 : Rule := ⟨.provisions, "港口经营人、港口理货业务经营人以及从事船舶港口服务、港口设施设备和机械租赁维修的经营人从事港口经营和理货等业务，", "遵守", "有关法律、法规、规章以及相关服务标准和规范的规定", []⟩
theorem rule_82fe368a224f_15 (e : Evidence) :
    review check_82fe368a224f_15 e = .unmet ↔ gap check_82fe368a224f_15 e :=
  gap_iff check_82fe368a224f_15 e
example : tests check_82fe368a224f_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第三十二条（节选）　危险货物港口建设项目应当符合国土空间规划和港口总体规划，
规划方案核对
-/
def check_82fe368a224f_32 : Rule := ⟨.planning, "危险货物港口建设项目", "符合", "国土空间规划和港口总体规划", []⟩
theorem rule_82fe368a224f_32 (e : Evidence) :
    review check_82fe368a224f_32 e = .unmet ↔ gap check_82fe368a224f_32 e :=
  gap_iff check_82fe368a224f_32 e
example : tests check_82fe368a224f_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

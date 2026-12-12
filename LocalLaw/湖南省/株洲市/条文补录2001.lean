import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第四条（节选）　乡（镇）人民政府负责本行政区域内村庄规划建设管理工作，明确机构和人员，履行以下职责：（一）村庄规划的组织编制、实施、修改和管理；（二）村庄资源和环境保护、历史文化保护、公共设施和公益事业建筑保护；（三）限额以下的小型工程和村民建房的施工与安全生产、工匠的监督与管理；（四）收集整理村庄规划建设管理中的文件、图纸等资料，并建立档案；（五）行使法律法规规定的行政执法权；（六）其他。
清单职责适用
-/
def check_ae0edef0af31_4 : Rule := ⟨.responsibility, "乡（镇）人民政府负责本行政区域内村庄规划建设管理工作，明确机构和人员，履行以下职责：", ["村庄规划的组织编制、实施、修改和管理", "村庄资源和环境保护、历史文化保护、公共设施和公益事业建筑保护", "限额以下的小型工程和村民建房的施工与安全生产、工匠的监督与管理", "收集整理村庄规划建设管理中的文件、图纸等资料，并建立档案", "行使法律法规规定的行政执法权", "其他"]⟩
theorem rule_ae0edef0af31_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_ae0edef0af31_4.items[k]? = some s) (a : eligible e s) :
    review check_ae0edef0af31_4 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_ae0edef0af31_4 e k s h a
example : tests check_ae0edef0af31_4 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第三十五条（节选）　在城市河道管理范围内不得从事以下活动：（一）倾倒废弃物、垃圾；（二）种植蔬菜、饲养家禽家畜；（三）擅自从事餐饮、食品加工、摆摊设点等经营活动；（四）擅自搭建建（构）筑物或者堆放物品、物料；（五）违规取土；（六）法律法规禁止的其他活动。
清单禁止适用
-/
def check_28ac0bec9152_35 : Rule := ⟨.prohibition, "在城市河道管理范围内不得从事以下活动：", ["倾倒废弃物、垃圾", "种植蔬菜、饲养家禽家畜", "擅自从事餐饮、食品加工、摆摊设点等经营活动", "擅自搭建建（构）筑物或者堆放物品、物料", "违规取土", "法律法规禁止的其他活动"]⟩
theorem rule_28ac0bec9152_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_28ac0bec9152_35.items[k]? = some s) (a : eligible e s) :
    review check_28ac0bec9152_35 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_28ac0bec9152_35 e k s h a
example : tests check_28ac0bec9152_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第三十六条（节选）　集贸市场和各类专业市场应当达到下列要求：（一）保持场内环境卫生整洁、设施完好；（二）保持场内通道畅通；（三）场内经营者按照核定的经营范围、经营方式，在指定区域经营。
清单义务适用
-/
def check_28ac0bec9152_36 : Rule := ⟨.duty, "集贸市场和各类专业市场应当达到下列要求：", ["保持场内环境卫生整洁、设施完好", "保持场内通道畅通", "场内经营者按照核定的经营范围、经营方式，在指定区域经营"]⟩
theorem rule_28ac0bec9152_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_28ac0bec9152_36.items[k]? = some s) (a : eligible e s) :
    review check_28ac0bec9152_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_28ac0bec9152_36 e k s h a
example : tests check_28ac0bec9152_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第四十六条（节选）　城市管理部门开展执法活动，可以依法采取以下措施：（一）以勘验、拍照、录音、摄像等方式进行现场取证；（二）在现场设置警示标志；（三）询问案件当事人、证人等；（四）查阅、调取、复制有关文件资料等；（五）法律法规规定的其他措施。
清单许可适用
-/
def check_28ac0bec9152_46 : Rule := ⟨.option, "城市管理部门开展执法活动，可以依法采取以下措施：", ["以勘验、拍照、录音、摄像等方式进行现场取证", "在现场设置警示标志", "询问案件当事人、证人等", "查阅、调取、复制有关文件资料等", "法律法规规定的其他措施"]⟩
theorem rule_28ac0bec9152_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_28ac0bec9152_46.items[k]? = some s) (a : eligible e s) :
    review check_28ac0bec9152_46 e (k+1) = resolve .option (e.acted s) :=
  applicable check_28ac0bec9152_46 e k s h a
example : tests check_28ac0bec9152_46 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当采取下列措施支持海绵城市建设：（一）完善产业扶持政策，发展海绵城市建设相关产业；（二）鼓励、支持海绵城市建设科研和技术创新，推广应用先进适用的新材料、新技术、新产品；（三）建立多元化海绵城市建设投融资机制，鼓励吸引社会资本参与海绵城市建设管理；（四）建设海绵城市智慧监管系统，整合河湖水情、市政排水、水质监测、气象等相关信息，实现平台之间信息共享；（五）加强海绵城市宣传，增进社会公众理解、认同和支持。
清单义务适用
-/
def check_7d8ce92a3769_15 : Rule := ⟨.duty, "市、县（市、区）人民政府及其有关部门应当采取下列措施支持海绵城市建设：", ["完善产业扶持政策，发展海绵城市建设相关产业", "鼓励、支持海绵城市建设科研和技术创新，推广应用先进适用的新材料、新技术、新产品", "建立多元化海绵城市建设投融资机制，鼓励吸引社会资本参与海绵城市建设管理", "建设海绵城市智慧监管系统，整合河湖水情、市政排水、水质监测、气象等相关信息，实现平台之间信息共享", "加强海绵城市宣传，增进社会公众理解、认同和支持"]⟩
theorem rule_7d8ce92a3769_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_7d8ce92a3769_15.items[k]? = some s) (a : eligible e s) :
    review check_7d8ce92a3769_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7d8ce92a3769_15 e k s h a
example : tests check_7d8ce92a3769_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第四条（节选）　电力企业应当做好下列电力设施保护工作：（一）建立健全电力设施安全保护制度和风险防控机制，落实安全保护责任；（二）按照国家、省的相关规定和标准设置清晰醒目的安全警示标志，明确注意事项；（三）对电力设施进行巡查、维护和检修，及时采取措施消除安全隐患；（四）加强人防、物防和技防建设，提高电力设施防护水平；（五）劝阻、制止危害电力设施的违法行为，并及时向有关部门报告；（六）配合政府和有关部门依法开展电力设施保护行政执法工作；（七）法律、法规规定的其他工作。
清单义务适用
-/
def check_c4140f9d5dbf_4 : Rule := ⟨.duty, "电力企业应当做好下列电力设施保护工作：", ["建立健全电力设施安全保护制度和风险防控机制，落实安全保护责任", "按照国家、省的相关规定和标准设置清晰醒目的安全警示标志，明确注意事项", "对电力设施进行巡查、维护和检修，及时采取措施消除安全隐患", "加强人防、物防和技防建设，提高电力设施防护水平", "劝阻、制止危害电力设施的违法行为，并及时向有关部门报告", "配合政府和有关部门依法开展电力设施保护行政执法工作", "法律、法规规定的其他工作"]⟩
theorem rule_c4140f9d5dbf_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_c4140f9d5dbf_4.items[k]? = some s) (a : eligible e s) :
    review check_c4140f9d5dbf_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c4140f9d5dbf_4 e k s h a
example : tests check_c4140f9d5dbf_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

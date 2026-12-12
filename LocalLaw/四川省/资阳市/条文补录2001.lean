import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第十二条（节选）　山体保护专项规划应当明确以下内容：（一）山体保护名录；（二）保护范围；（三）法定图则；（四）分级保护范围和措施；（五）修复治理要求；（六）有关设施的规划建设要求；（七）国家、省重点保护野生动植物专项保护措施；（八）文物保护措施；（九）其他应当明确的内容。
清单义务适用
-/
def check_a770aac2e55d_12 : Rule := ⟨.duty, "山体保护专项规划应当明确以下内容：", ["山体保护名录", "保护范围", "法定图则", "分级保护范围和措施", "修复治理要求", "有关设施的规划建设要求", "国家、省重点保护野生动植物专项保护措施", "文物保护措施", "其他应当明确的内容"]⟩
theorem rule_a770aac2e55d_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_a770aac2e55d_12.items[k]? = some s) (a : eligible e s) :
    review check_a770aac2e55d_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a770aac2e55d_12 e k s h a
example : tests check_a770aac2e55d_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第十三条（节选）　市、县（区）人民政府及其有关部门在依法依规、风险可控的前提下，应当畅通市场主体融资渠道，降低市场主体融资成本，可以采取下列措施：（一）加强公益性融资服务平台建设，提供融资对接服务；（二）推动市公共数据运营服务平台、市公共信用信息平台和金融机构共享公共数据；（三）完善普惠金融体系，构建中小微企业金融服务长效机制，合理增加对民营企业、中小微企业的信贷投放；（四）完善以政府为主导的融资担保体系，鼓励政府性融资担保机构与商业性融资担保机构合作开展中小微企业融资担保业务，完善融资担保风险补偿机制；（五）鼓励符合条件的企业通过境内外资本市场上市、发行债券等方式，扩大融资规模；（六）其他融资引导措施。
清单许可适用
-/
def check_e2b28ad575cd_13 : Rule := ⟨.option, "市、县（区）人民政府及其有关部门在依法依规、风险可控的前提下，应当畅通市场主体融资渠道，降低市场主体融资成本，可以采取下列措施：", ["加强公益性融资服务平台建设，提供融资对接服务", "推动市公共数据运营服务平台、市公共信用信息平台和金融机构共享公共数据", "完善普惠金融体系，构建中小微企业金融服务长效机制，合理增加对民营企业、中小微企业的信贷投放", "完善以政府为主导的融资担保体系，鼓励政府性融资担保机构与商业性融资担保机构合作开展中小微企业融资担保业务，完善融资担保风险补偿机制", "鼓励符合条件的企业通过境内外资本市场上市、发行债券等方式，扩大融资规模", "其他融资引导措施"]⟩
theorem rule_e2b28ad575cd_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_e2b28ad575cd_13.items[k]? = some s) (a : eligible e s) :
    review check_e2b28ad575cd_13 e (k+1) = resolve .option (e.acted s) :=
  applicable check_e2b28ad575cd_13 e k s h a
example : tests check_e2b28ad575cd_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第三十二条（节选）　砂石、陶瓷、水泥生产和混凝土、砂浆搅拌等易产生扬尘的生产加工应当采取下列措施防治扬尘污染：（一）采取集中收集处理和密闭、围挡、遮盖、清扫、洒水等措施，防止生产加工和内部物料的堆存、传输、装卸等环节产生扬尘污染；（二）场内运输道路进行铺装或者硬化处理，并及时清扫、洒水，保持道路整洁；（三）法律、法规规定的其他措施。
清单义务适用
-/
def check_575e05332953_32 : Rule := ⟨.duty, "砂石、陶瓷、水泥生产和混凝土、砂浆搅拌等易产生扬尘的生产加工应当采取下列措施防治扬尘污染：", ["采取集中收集处理和密闭、围挡、遮盖、清扫、洒水等措施，防止生产加工和内部物料的堆存、传输、装卸等环节产生扬尘污染", "场内运输道路进行铺装或者硬化处理，并及时清扫、洒水，保持道路整洁", "法律、法规规定的其他措施"]⟩
theorem rule_575e05332953_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_575e05332953_32.items[k]? = some s) (a : eligible e s) :
    review check_575e05332953_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_575e05332953_32 e k s h a
example : tests check_575e05332953_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第六条（节选）　街道办事处（乡镇人民政府）履行以下职责：（一）组织、指导、协调本辖区内业主大会的设立和业主委员会选举、换届；（二）指导、督促业主大会、业主委员会、物业服务人依法、依约履行职责；（三）调解处理物业管理纠纷，协调社区建设与物业管理的关系；（四）组织、推动老旧小区实施物业管理；（五）负责落实县级以上地方人民政府依法采取的应急措施，指导业主委员会、物业服务人开展应对工作，所需物资和资金纳入政府应急体系管理；（六）法律法规规定的与物业管理活动相关的其他职责。
清单职责适用
-/
def check_8a1feecfd901_6 : Rule := ⟨.responsibility, "街道办事处（乡镇人民政府）履行以下职责：", ["组织、指导、协调本辖区内业主大会的设立和业主委员会选举、换届", "指导、督促业主大会、业主委员会、物业服务人依法、依约履行职责", "调解处理物业管理纠纷，协调社区建设与物业管理的关系", "组织、推动老旧小区实施物业管理", "负责落实县级以上地方人民政府依法采取的应急措施，指导业主委员会、物业服务人开展应对工作，所需物资和资金纳入政府应急体系管理", "法律法规规定的与物业管理活动相关的其他职责"]⟩
theorem rule_8a1feecfd901_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_8a1feecfd901_6.items[k]? = some s) (a : eligible e s) :
    review check_8a1feecfd901_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_8a1feecfd901_6 e k s h a
example : tests check_8a1feecfd901_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

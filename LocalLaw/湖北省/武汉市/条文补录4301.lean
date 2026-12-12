import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第二十七条（节选）　在人民调解活动中，当事人享有下列权利：（一）要求更换人民调解员；（二）委托代理人参加调解；（三）自主决定接受、不接受或者终止调解；（四）不受压制强迫，表达真实意愿，提出合理要求；（五）自愿达成调解协议。
逐项权利核对
-/
def check_48547aa4c076_27 : Rule := ⟨.right, "在人民调解活动中，当事人享有下列权利：", ["要求更换人民调解员", "委托代理人参加调解", "自主决定接受、不接受或者终止调解", "不受压制强迫，表达真实意愿，提出合理要求", "自愿达成调解协议"]⟩
theorem rule_48547aa4c076_27 (e : Evidence) (k : Nat) (s : String) (h : check_48547aa4c076_27.items[k]? = some s) :
    (review check_48547aa4c076_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_48547aa4c076_27 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_48547aa4c076_27 e k s h, applicable check_48547aa4c076_27 e k s h⟩
example : probes check_48547aa4c076_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第十九条（节选）　市、区人民政府应当将失能老年人家庭成员照护培训纳入政府购买养老服务目录，为失能老年人家庭成员照护者提供下列服务：（一）家庭照护知识和技能培训；（二）心理健康咨询和健康管理；（三）防诈骗宣传、安全指导和紧急救援；（四）国家、省、市规定的其他服务。
逐项履行核对
-/
def check_44df46b30abd_19 : Rule := ⟨.duty, "市、区人民政府应当将失能老年人家庭成员照护培训纳入政府购买养老服务目录，为失能老年人家庭成员照护者提供下列服务：", ["家庭照护知识和技能培训", "心理健康咨询和健康管理", "防诈骗宣传、安全指导和紧急救援", "国家、省、市规定的其他服务"]⟩
theorem rule_44df46b30abd_19 (e : Evidence) (k : Nat) (s : String) (h : check_44df46b30abd_19.items[k]? = some s) :
    (review check_44df46b30abd_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_44df46b30abd_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_44df46b30abd_19 e k s h, applicable check_44df46b30abd_19 e k s h⟩
example : probes check_44df46b30abd_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第十九条（节选）　当事人可以依法自主选择下列纠纷化解途径：（一）和解；（二）调解；（三）行政裁决；（四）行政复议；（五）仲裁；（六）诉讼；（七）法律法规规定的其他途径。
逐项权限核对
-/
def check_a15f76180be2_19 : Rule := ⟨.option, "当事人可以依法自主选择下列纠纷化解途径：", ["和解", "调解", "行政裁决", "行政复议", "仲裁", "诉讼", "法律法规规定的其他途径"]⟩
theorem rule_a15f76180be2_19 (e : Evidence) (k : Nat) (s : String) (h : check_a15f76180be2_19.items[k]? = some s) :
    (review check_a15f76180be2_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a15f76180be2_19 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_a15f76180be2_19 e k s h, applicable check_a15f76180be2_19 e k s h⟩
example : probes check_a15f76180be2_19 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第三十一条（节选）　任何单位和个人不得有下列违反停车管理规定的行为：（一）擅自设置、撤除道路停车泊位；（二）设置障碍影响机动车在道路停车泊位内停放；（三）涂改、损坏或者擅自撤除道路停车泊位的设施；（四）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_d0d85bf6baa2_31 : Rule := ⟨.prohibition, "任何单位和个人不得有下列违反停车管理规定的行为：", ["擅自设置、撤除道路停车泊位", "设置障碍影响机动车在道路停车泊位内停放", "涂改、损坏或者擅自撤除道路停车泊位的设施", "法律、法规禁止的其他行为"]⟩
theorem rule_d0d85bf6baa2_31 (e : Evidence) (k : Nat) (s : String) (h : check_d0d85bf6baa2_31.items[k]? = some s) :
    (review check_d0d85bf6baa2_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d0d85bf6baa2_31 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_d0d85bf6baa2_31 e k s h, applicable check_d0d85bf6baa2_31 e k s h⟩
example : probes check_d0d85bf6baa2_31 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第三十三条（节选）　驾驶员在从事巡游车营运服务过程中不得有下列拒载乘客的行为：（一）在车辆空车待租状态下，停车问询、得知乘客去向后拒绝载客的；（二）在车辆空车待租状态下，在乘客集散点或者路边待租时拒绝载客的；（三）接受电召等预约服务后，未按照承诺提供服务的；（四）在经营区域内以自定营运目的地等方式挑选乘客的；（五）其他无正当理由拒绝载客的。
逐项禁令核对
-/
def check_4def67cc9945_33 : Rule := ⟨.prohibition, "驾驶员在从事巡游车营运服务过程中不得有下列拒载乘客的行为：", ["在车辆空车待租状态下，停车问询、得知乘客去向后拒绝载客的", "在车辆空车待租状态下，在乘客集散点或者路边待租时拒绝载客的", "接受电召等预约服务后，未按照承诺提供服务的", "在经营区域内以自定营运目的地等方式挑选乘客的", "其他无正当理由拒绝载客的"]⟩
theorem rule_4def67cc9945_33 (e : Evidence) (k : Nat) (s : String) (h : check_4def67cc9945_33.items[k]? = some s) :
    (review check_4def67cc9945_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4def67cc9945_33 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4def67cc9945_33 e k s h, applicable check_4def67cc9945_33 e k s h⟩
example : probes check_4def67cc9945_33 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第四十六条（节选）　燃气主管部门和市燃气管理机构应当为燃气经营者、燃气器具安装维修企业、燃气工程建设单位和用户提供下列指导和服务：（一）公布行政许可条件和程序，简化审批流程；（二）建立燃气电子信息查询系统，提供相关信息服务；（三）定期进行燃气行业调查和统计；（四）组织燃气行业从业人员进行专业知识培训；（五）提供燃气专业技术指导和服务。
逐项履行核对
-/
def check_6d4f35d209c5_46 : Rule := ⟨.duty, "燃气主管部门和市燃气管理机构应当为燃气经营者、燃气器具安装维修企业、燃气工程建设单位和用户提供下列指导和服务：", ["公布行政许可条件和程序，简化审批流程", "建立燃气电子信息查询系统，提供相关信息服务", "定期进行燃气行业调查和统计", "组织燃气行业从业人员进行专业知识培训", "提供燃气专业技术指导和服务"]⟩
theorem rule_6d4f35d209c5_46 (e : Evidence) (k : Nat) (s : String) (h : check_6d4f35d209c5_46.items[k]? = some s) :
    (review check_6d4f35d209c5_46 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6d4f35d209c5_46 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6d4f35d209c5_46 e k s h, applicable check_6d4f35d209c5_46 e k s h⟩
example : probes check_6d4f35d209c5_46 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第四十五条（节选）　知识产权管理部门可以向符合条件的知识产权服务机构购买下列公共服务：（一）政府重大经济科技活动知识产权分析评议和行业知识产权预警分析；（二）企业知识产权信息利用、知识产权战略制定、知识产权规范管理标准咨询认证；（三）知识产权人才培养和小微企业维权援助；（四）其他符合政府购买服务条件的知识产权服务。
逐项权限核对
-/
def check_be4e22bd5afe_45 : Rule := ⟨.option, "知识产权管理部门可以向符合条件的知识产权服务机构购买下列公共服务：", ["政府重大经济科技活动知识产权分析评议和行业知识产权预警分析", "企业知识产权信息利用、知识产权战略制定、知识产权规范管理标准咨询认证", "知识产权人才培养和小微企业维权援助", "其他符合政府购买服务条件的知识产权服务"]⟩
theorem rule_be4e22bd5afe_45 (e : Evidence) (k : Nat) (s : String) (h : check_be4e22bd5afe_45.items[k]? = some s) :
    (review check_be4e22bd5afe_45 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_be4e22bd5afe_45 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_be4e22bd5afe_45 e k s h, applicable check_be4e22bd5afe_45 e k s h⟩
example : probes check_be4e22bd5afe_45 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第七条（节选）　台湾同胞投资者在本市可以采取下列形式进行投资：（一）举办独资经营企业、合资经营企业、合作经营企业、合伙经营企业；（二）在规定的区域内从事个体经营；（三）开展补偿贸易、加工装配、合作生产；（四）购买企业的股票、债券；（五）购买、承包、租赁企业；（六）依法取得土地使用权，并按照规定从事土地开发经营；（七）法律、行政法规规定的其他投资形式。
逐项权限核对
-/
def check_22888001b60e_7 : Rule := ⟨.option, "台湾同胞投资者在本市可以采取下列形式进行投资：", ["举办独资经营企业、合资经营企业、合作经营企业、合伙经营企业", "在规定的区域内从事个体经营", "开展补偿贸易、加工装配、合作生产", "购买企业的股票、债券", "购买、承包、租赁企业", "依法取得土地使用权，并按照规定从事土地开发经营", "法律、行政法规规定的其他投资形式"]⟩
theorem rule_22888001b60e_7 (e : Evidence) (k : Nat) (s : String) (h : check_22888001b60e_7.items[k]? = some s) :
    (review check_22888001b60e_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_22888001b60e_7 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_22888001b60e_7 e k s h, applicable check_22888001b60e_7 e k s h⟩
example : probes check_22888001b60e_7 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第十四条（节选）　开发区不得举办下列项目：（一）技术落后或设备陈旧的；（二）造成环境污染的；（三）其他属国家明令禁止的。
逐项禁令核对
-/
def check_159c8e3f5e67_14 : Rule := ⟨.prohibition, "开发区不得举办下列项目：", ["技术落后或设备陈旧的", "造成环境污染的", "其他属国家明令禁止的"]⟩
theorem rule_159c8e3f5e67_14 (e : Evidence) (k : Nat) (s : String) (h : check_159c8e3f5e67_14.items[k]? = some s) :
    (review check_159c8e3f5e67_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_159c8e3f5e67_14 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_159c8e3f5e67_14 e k s h, applicable check_159c8e3f5e67_14 e k s h⟩
example : probes check_159c8e3f5e67_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement

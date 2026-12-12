import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第二十一条（节选）　管线单位负责所属管线的设施维护和日常管理，履行以下职责：（一）建立管线安全管理制度，配备专业技术人员和专职安全管理人员，对相关人员进行安全生产教育，接受有关部门和管廊运营单位的监督检查；（二）编制实施管线维护和巡检计划，对管线进行日常巡检、维护，并做好记录，记录副本送交管廊运营单位备查；（三）严格执行相关安全技术规程，依据管线设计使用年限和运行状态，对老旧管线及时进行更新改造；（四）对管线及其附属设施进行维护和改造，应当对管廊及已有管线采取防护措施，实施明火作业应当符合消防要求，并及时清理作业垃圾；（五）建立管线档案信息管理制度，配合做好管线普查工作；（六）制定管线管理应急预案并报管廊运营单位备案，定期开展应急演练；（七）保障管线设施和维护日常管理应当履行的其他职责。
清单职责适用
-/
def check_b49acdd4bc7e_21 : Rule := ⟨.responsibility, "管线单位负责所属管线的设施维护和日常管理，履行以下职责：", ["建立管线安全管理制度，配备专业技术人员和专职安全管理人员，对相关人员进行安全生产教育，接受有关部门和管廊运营单位的监督检查", "编制实施管线维护和巡检计划，对管线进行日常巡检、维护，并做好记录，记录副本送交管廊运营单位备查", "严格执行相关安全技术规程，依据管线设计使用年限和运行状态，对老旧管线及时进行更新改造", "对管线及其附属设施进行维护和改造，应当对管廊及已有管线采取防护措施，实施明火作业应当符合消防要求，并及时清理作业垃圾", "建立管线档案信息管理制度，配合做好管线普查工作", "制定管线管理应急预案并报管廊运营单位备案，定期开展应急演练", "保障管线设施和维护日常管理应当履行的其他职责"]⟩
theorem rule_b49acdd4bc7e_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_b49acdd4bc7e_21.items[k]? = some s) (a : eligible e s) :
    review check_b49acdd4bc7e_21 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_b49acdd4bc7e_21 e k s h a
example : tests check_b49acdd4bc7e_21 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第六条（节选）　乡镇人民政府、街道办事处负责基层社会治理的具体工作，履行以下职责：（一）支持和促进村（居）民委员会、社区等自治组织开展基层社会治理；（二）组织动员辖区单位和各类社会组织参与平安建设；（三）组织开展辖区法治宣传教育及公共法律服务工作；（四）健全完善辖区矛盾纠纷多元化化解机制，畅通群众利益诉求表达渠道，预防、排查、化解事关群众切身利益的矛盾纠纷；（五）根据县（区）人民政府的统一安排，组织实施辖区环境整治、街巷治理、突发事件应对等工作；（六）对村（居）民委员会、社区完成基层社会治理目标、管理与服务效能、经费使用等进行监督检查；（七）其他应当履行的职责。
清单职责适用
-/
def check_f0e6ee2ddbb1_6 : Rule := ⟨.responsibility, "乡镇人民政府、街道办事处负责基层社会治理的具体工作，履行以下职责：", ["支持和促进村（居）民委员会、社区等自治组织开展基层社会治理", "组织动员辖区单位和各类社会组织参与平安建设", "组织开展辖区法治宣传教育及公共法律服务工作", "健全完善辖区矛盾纠纷多元化化解机制，畅通群众利益诉求表达渠道，预防、排查、化解事关群众切身利益的矛盾纠纷", "根据县（区）人民政府的统一安排，组织实施辖区环境整治、街巷治理、突发事件应对等工作", "对村（居）民委员会、社区完成基层社会治理目标、管理与服务效能、经费使用等进行监督检查", "其他应当履行的职责"]⟩
theorem rule_f0e6ee2ddbb1_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0e6ee2ddbb1_6.items[k]? = some s) (a : eligible e s) :
    review check_f0e6ee2ddbb1_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_f0e6ee2ddbb1_6 e k s h a
example : tests check_f0e6ee2ddbb1_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第十条（节选）　省人民政府水行政主管部门履行下列主要职责：（一）审查云龙水库保护总体规划；（二）制定云龙水库保护区综合治理目标责任，并检查、督促、考核完成情况；（三）指导、监督下级工作机构和有关县（区）人民政府及其相关部门做好云龙水库水资源保护工作；（四）协调解决云龙水库水资源保护工作中的有关问题。
逐项分工核对
-/
def check_59a511bca632_10 : Rule := ⟨.responsibility, "省人民政府水行政主管部门履行下列主要职责：", ["审查云龙水库保护总体规划", "制定云龙水库保护区综合治理目标责任，并检查、督促、考核完成情况", "指导、监督下级工作机构和有关县（区）人民政府及其相关部门做好云龙水库水资源保护工作", "协调解决云龙水库水资源保护工作中的有关问题"]⟩
theorem rule_59a511bca632_10 (e : Evidence) (k : Nat) (s : String) (h : check_59a511bca632_10.items[k]? = some s) :
    (review check_59a511bca632_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_59a511bca632_10 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_59a511bca632_10 e k s h, applicable check_59a511bca632_10 e k s h⟩
example : probes check_59a511bca632_10 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第七条（节选）　重大事项议案、报告应当包括下列主要内容:（一）基本情况以及拟解决的主要问题；（二）有关法律依据和政策依据；（三）决策方案；（四）需要提交的其他有关资料。
逐项履行核对
-/
def check_0669701bbd59_7 : Rule := ⟨.duty, "重大事项议案、报告应当包括下列主要内容:", ["基本情况以及拟解决的主要问题", "有关法律依据和政策依据", "决策方案", "需要提交的其他有关资料"]⟩
theorem rule_0669701bbd59_7 (e : Evidence) (k : Nat) (s : String) (h : check_0669701bbd59_7.items[k]? = some s) :
    (review check_0669701bbd59_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0669701bbd59_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0669701bbd59_7 e k s h, applicable check_0669701bbd59_7 e k s h⟩
example : probes check_0669701bbd59_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第十二条（节选）　协商代表应当真实反映和代表本方的意愿，履行下列职责:（一）参加工资集体协商，提出协商意见；（二）收集、提供与工资集体协商有关的信息资料；（三）参加工资集体协商争议的处理；（四）监督工资专项集体合同的履行；（五）法律、法规规定的其他职责。
逐项履行核对
-/
def check_0cffaca70271_12 : Rule := ⟨.duty, "协商代表应当真实反映和代表本方的意愿，履行下列职责:", ["参加工资集体协商，提出协商意见", "收集、提供与工资集体协商有关的信息资料", "参加工资集体协商争议的处理", "监督工资专项集体合同的履行", "法律、法规规定的其他职责"]⟩
theorem rule_0cffaca70271_12 (e : Evidence) (k : Nat) (s : String) (h : check_0cffaca70271_12.items[k]? = some s) :
    (review check_0cffaca70271_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0cffaca70271_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0cffaca70271_12 e k s h, applicable check_0cffaca70271_12 e k s h⟩
example : probes check_0cffaca70271_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第三十六条（节选）　读者在公共图书馆享有下列权利：（一）平等获取信息和知识；（二）免费、平等获得公共图书馆提供的基本服务；（三）向公共图书馆提出意见、建议；（四）按照有关规定获得公共图书馆提供的其他服务；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_3da02191aee0_36 : Rule := ⟨.right, "读者在公共图书馆享有下列权利：", ["平等获取信息和知识", "免费、平等获得公共图书馆提供的基本服务", "向公共图书馆提出意见、建议", "按照有关规定获得公共图书馆提供的其他服务", "法律、法规规定的其他权利"]⟩
theorem rule_3da02191aee0_36 (e : Evidence) (k : Nat) (s : String) (h : check_3da02191aee0_36.items[k]? = some s) :
    (review check_3da02191aee0_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3da02191aee0_36 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3da02191aee0_36 e k s h, applicable check_3da02191aee0_36 e k s h⟩
example : probes check_3da02191aee0_36 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第八条（节选）　劳动监察人员依法行使下列职权：（一）对用人单位和中介服务机构遵守劳动和社会保障法律、法规的情况进行检查；（二）了解、查阅与监察事项有关的情况和资料，并取证；（三）责成用人单位停止或纠正违反劳动和社会保障法律、法规的行为；（四）法律、法规赋予的其他职权。
逐项职权核对
-/
def check_3721f41a2614_8 : Rule := ⟨.power, "劳动监察人员依法行使下列职权：", ["对用人单位和中介服务机构遵守劳动和社会保障法律、法规的情况进行检查", "了解、查阅与监察事项有关的情况和资料，并取证", "责成用人单位停止或纠正违反劳动和社会保障法律、法规的行为", "法律、法规赋予的其他职权"]⟩
theorem rule_3721f41a2614_8 (e : Evidence) (k : Nat) (s : String) (h : check_3721f41a2614_8.items[k]? = some s) :
    (review check_3721f41a2614_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3721f41a2614_8 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_3721f41a2614_8 e k s h, applicable check_3721f41a2614_8 e k s h⟩
example : probes check_3721f41a2614_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第三十四条（节选）　生产经营单位从业人员享有下列权利：（一）了解作业场所、工作岗位的安全生产状况和职业危害因素以及防范和应急措施；（二）参加安全生产教育和培训；（三）对本单位安全生产工作提出建议，对存在的问题提出批评、检举和控告；（四）拒绝违章指挥和强令冒险作业，发现直接危及人身安全的紧急情况时，有权停止作业或者在采取可能的应急措施后撤离作业场所；（五）因生产安全事故受到损害的，除依法享有工伤保险外，依照有关民事法律尚有获得赔偿的权利的，有权提出赔偿要求；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_2f23ad7f1a9c_34 : Rule := ⟨.right, "生产经营单位从业人员享有下列权利：", ["了解作业场所、工作岗位的安全生产状况和职业危害因素以及防范和应急措施", "参加安全生产教育和培训", "对本单位安全生产工作提出建议，对存在的问题提出批评、检举和控告", "拒绝违章指挥和强令冒险作业，发现直接危及人身安全的紧急情况时，有权停止作业或者在采取可能的应急措施后撤离作业场所", "因生产安全事故受到损害的，除依法享有工伤保险外，依照有关民事法律尚有获得赔偿的权利的，有权提出赔偿要求", "法律、法规规定的其他权利"]⟩
theorem rule_2f23ad7f1a9c_34 (e : Evidence) (k : Nat) (s : String) (h : check_2f23ad7f1a9c_34.items[k]? = some s) :
    (review check_2f23ad7f1a9c_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2f23ad7f1a9c_34 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_2f23ad7f1a9c_34 e k s h, applicable check_2f23ad7f1a9c_34 e k s h⟩
example : probes check_2f23ad7f1a9c_34 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第七条（节选）　村（居）民委员会应当设置专人专岗负责未成年人保护工作，协助政府和有关部门开展下列工作：（一）宣传未成年人保护方面的法律法规，开展知识培训；（二）组织开展家庭教育培训，指导、帮助和督促未成年人的父母或者其他监护人依法履行监护职责；（三）建立留守未成年人、困境未成年人信息档案，定期走访了解其家庭监护和就学等情况，给予关爱帮扶；（四）关注未成年人委托照护情况，发现被委托人缺乏照护能力、怠于履行照护职责等情况，应当及时向乡（镇）人民政府、街道办事处报告，并告知未成年人的父母或者其他监护人，帮助、督促被委托人履行照护职责；（五）协助完成其他工作。
逐项履行核对
-/
def check_56303d26da9f_7 : Rule := ⟨.duty, "村（居）民委员会应当设置专人专岗负责未成年人保护工作，协助政府和有关部门开展下列工作：", ["宣传未成年人保护方面的法律法规，开展知识培训", "组织开展家庭教育培训，指导、帮助和督促未成年人的父母或者其他监护人依法履行监护职责", "建立留守未成年人、困境未成年人信息档案，定期走访了解其家庭监护和就学等情况，给予关爱帮扶", "关注未成年人委托照护情况，发现被委托人缺乏照护能力、怠于履行照护职责等情况，应当及时向乡（镇）人民政府、街道办事处报告，并告知未成年人的父母或者其他监护人，帮助、督促被委托人履行照护职责", "协助完成其他工作"]⟩
theorem rule_56303d26da9f_7 (e : Evidence) (k : Nat) (s : String) (h : check_56303d26da9f_7.items[k]? = some s) :
    (review check_56303d26da9f_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_56303d26da9f_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_56303d26da9f_7 e k s h, applicable check_56303d26da9f_7 e k s h⟩
example : probes check_56303d26da9f_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第六条（节选）　县级以上民族事务主管部门在少数民族语言文字工作中履行下列主要职责：（一）宣传贯彻少数民族语言文字的法律、法规及政策；（二）依法保障各少数民族使用本民族语言文字的权利；（三）监督和检查规范使用少数民族语言文字的情况；（四）指导少数民族语言文字报刊、广播影视、出版物等的译制、播出、出版；（五）保护和抢救少数民族语言文字和以少数民族语言文字为载体传承的民族传统文化；（六）推进少数民族语言文字工作的合作交流和人才培养。
逐项分工核对
-/
def check_8eb53944d164_6 : Rule := ⟨.responsibility, "县级以上民族事务主管部门在少数民族语言文字工作中履行下列主要职责：", ["宣传贯彻少数民族语言文字的法律、法规及政策", "依法保障各少数民族使用本民族语言文字的权利", "监督和检查规范使用少数民族语言文字的情况", "指导少数民族语言文字报刊、广播影视、出版物等的译制、播出、出版", "保护和抢救少数民族语言文字和以少数民族语言文字为载体传承的民族传统文化", "推进少数民族语言文字工作的合作交流和人才培养"]⟩
theorem rule_8eb53944d164_6 (e : Evidence) (k : Nat) (s : String) (h : check_8eb53944d164_6.items[k]? = some s) :
    (review check_8eb53944d164_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8eb53944d164_6 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_8eb53944d164_6 e k s h, applicable check_8eb53944d164_6 e k s h⟩
example : probes check_8eb53944d164_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第九条（节选）　县级以上地方总工会劳动法律监督委员会履行下列职责:（一）接受本行政区域内有关用人单位违反劳动法律、法规的情况反映，接受下级工会劳动法律监督委员会有关用人单位违反劳动法律、法规的报告，并根据情况及时组织调查；（二）根据调查情况，提请本级工会向用人单位发出《工会劳动法律监督意见书》或者向同级人民政府人力资源社会保障等有关行政部门发出《工会劳动法律监督建议书》；（三）参与同级人民政府人力资源社会保障等有关行政部门对用人单位遵守劳动法律、法规情况的检查；（四）指导本行政区域内产业（行业）工会、区域工会和基层工会的劳动法律监督工作；（五）办理上级工会劳动法律监督委员会交办的事项。
逐项分工核对
-/
def check_b1b055269ebd_9 : Rule := ⟨.responsibility, "县级以上地方总工会劳动法律监督委员会履行下列职责:", ["接受本行政区域内有关用人单位违反劳动法律、法规的情况反映，接受下级工会劳动法律监督委员会有关用人单位违反劳动法律、法规的报告，并根据情况及时组织调查", "根据调查情况，提请本级工会向用人单位发出《工会劳动法律监督意见书》或者向同级人民政府人力资源社会保障等有关行政部门发出《工会劳动法律监督建议书》", "参与同级人民政府人力资源社会保障等有关行政部门对用人单位遵守劳动法律、法规情况的检查", "指导本行政区域内产业（行业）工会、区域工会和基层工会的劳动法律监督工作", "办理上级工会劳动法律监督委员会交办的事项"]⟩
theorem rule_b1b055269ebd_9 (e : Evidence) (k : Nat) (s : String) (h : check_b1b055269ebd_9.items[k]? = some s) :
    (review check_b1b055269ebd_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b1b055269ebd_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_b1b055269ebd_9 e k s h, applicable check_b1b055269ebd_9 e k s h⟩
example : probes check_b1b055269ebd_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第十条（节选）　产业（行业）工会、区域工会、基层工会劳动法律监督委员会履行下列职责:（一）对本产业（行业）、区域或者单位遵守劳动法律、法规情况进行监督；（二）受本级工会委派参与本产业（行业）、区域或者单位劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律、劳动定额管理等规章制度的制定、修改或者重大事项的决定；（三）接受对本产业（行业）、区域或者单位违反劳动法律、法规行为的情况反映，及时组织调查，并根据调查情况，提请本级工会向用人单位发出《工会劳动法律监督意见书》，委派工会劳动法律监督员参与劳动争议调解；（四）向上级工会劳动法律监督委员会报告本产业（行业）、区域或者单位违反劳动法律法规、侵犯职工合法权益的重大情况，提请上级工会发出《工会劳动法律监督意见书》或者提请县级以上地方总工会发出《工会劳动法律监督建议书》；（五）办理上级工会劳动法律监督委员会交办的事项。
逐项分工核对
-/
def check_b1b055269ebd_10 : Rule := ⟨.responsibility, "产业（行业）工会、区域工会、基层工会劳动法律监督委员会履行下列职责:", ["对本产业（行业）、区域或者单位遵守劳动法律、法规情况进行监督", "受本级工会委派参与本产业（行业）、区域或者单位劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律、劳动定额管理等规章制度的制定、修改或者重大事项的决定", "接受对本产业（行业）、区域或者单位违反劳动法律、法规行为的情况反映，及时组织调查，并根据调查情况，提请本级工会向用人单位发出《工会劳动法律监督意见书》，委派工会劳动法律监督员参与劳动争议调解", "向上级工会劳动法律监督委员会报告本产业（行业）、区域或者单位违反劳动法律法规、侵犯职工合法权益的重大情况，提请上级工会发出《工会劳动法律监督意见书》或者提请县级以上地方总工会发出《工会劳动法律监督建议书》", "办理上级工会劳动法律监督委员会交办的事项"]⟩
theorem rule_b1b055269ebd_10 (e : Evidence) (k : Nat) (s : String) (h : check_b1b055269ebd_10.items[k]? = some s) :
    (review check_b1b055269ebd_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b1b055269ebd_10 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_b1b055269ebd_10 e k s h, applicable check_b1b055269ebd_10 e k s h⟩
example : probes check_b1b055269ebd_10 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第十一条（节选）　工会劳动法律监督员应当具备下列条件:（一）经过统一培训、考核，取得《工会劳动法律监督员证》；（二）熟悉劳动法律、法规；（三）清正廉洁，忠于职守，积极维护职工合法权益。
逐项履行核对
-/
def check_b1b055269ebd_11 : Rule := ⟨.duty, "工会劳动法律监督员应当具备下列条件:", ["经过统一培训、考核，取得《工会劳动法律监督员证》", "熟悉劳动法律、法规", "清正廉洁，忠于职守，积极维护职工合法权益"]⟩
theorem rule_b1b055269ebd_11 (e : Evidence) (k : Nat) (s : String) (h : check_b1b055269ebd_11.items[k]? = some s) :
    (review check_b1b055269ebd_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b1b055269ebd_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b1b055269ebd_11 e k s h, applicable check_b1b055269ebd_11 e k s h⟩
example : probes check_b1b055269ebd_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第十二条（节选）　工会劳动法律监督员应当持证开展工作，履行下列职责:（一）参与工会劳动法律监督的调查工作；（二）参与劳动争议调解；（三）办理工会劳动法律监督委员会交办的其他事项。
逐项履行核对
-/
def check_b1b055269ebd_12 : Rule := ⟨.duty, "工会劳动法律监督员应当持证开展工作，履行下列职责:", ["参与工会劳动法律监督的调查工作", "参与劳动争议调解", "办理工会劳动法律监督委员会交办的其他事项"]⟩
theorem rule_b1b055269ebd_12 (e : Evidence) (k : Nat) (s : String) (h : check_b1b055269ebd_12.items[k]? = some s) :
    (review check_b1b055269ebd_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b1b055269ebd_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b1b055269ebd_12 e k s h, applicable check_b1b055269ebd_12 e k s h⟩
example : probes check_b1b055269ebd_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第九条（节选）　禁止建设工程勘察、设计单位和个人从事下列活动：（一）超越资质许可范围或者以其他建设工程勘察、设计单位的名义承揽建设工程勘察、设计业务；（二）允许其他单位或者个人以本单位的名义承揽建设工程勘察、设计业务；（三）未经注册执业人员同意，扣押和使用注册执业人员的注册证书、执业印章等法定执业凭证；（四）涂改、伪造或者使用涂改、伪造的建设工程勘察、设计单位的资质证书、图签、出图专用章和执业人员资格证书及执业印章。
逐项禁令核对
-/
def check_15849bb47fa9_9 : Rule := ⟨.prohibition, "禁止建设工程勘察、设计单位和个人从事下列活动：", ["超越资质许可范围或者以其他建设工程勘察、设计单位的名义承揽建设工程勘察、设计业务", "允许其他单位或者个人以本单位的名义承揽建设工程勘察、设计业务", "未经注册执业人员同意，扣押和使用注册执业人员的注册证书、执业印章等法定执业凭证", "涂改、伪造或者使用涂改、伪造的建设工程勘察、设计单位的资质证书、图签、出图专用章和执业人员资格证书及执业印章"]⟩
theorem rule_15849bb47fa9_9 (e : Evidence) (k : Nat) (s : String) (h : check_15849bb47fa9_9.items[k]? = some s) :
    (review check_15849bb47fa9_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_15849bb47fa9_9 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_15849bb47fa9_9 e k s h, applicable check_15849bb47fa9_9 e k s h⟩
example : probes check_15849bb47fa9_9 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第二十二条（节选）　投标人不得有下列串通投标的行为：（一）相互约定抬高或者压低投标报价的；（二）相互约定在招标项目中分别以高、中、低价位报价的；（三）投标人事先约定中标者而联合采取行动的；（四）排名第一的中标候选人无正当理由放弃中标且与排名第二的中标候选人价格相差较大的；（五）其他串通投标报价行为的。
逐项禁令核对
-/
def check_9f542fa7761f_22 : Rule := ⟨.prohibition, "投标人不得有下列串通投标的行为：", ["相互约定抬高或者压低投标报价的", "相互约定在招标项目中分别以高、中、低价位报价的", "投标人事先约定中标者而联合采取行动的", "排名第一的中标候选人无正当理由放弃中标且与排名第二的中标候选人价格相差较大的", "其他串通投标报价行为的"]⟩
theorem rule_9f542fa7761f_22 (e : Evidence) (k : Nat) (s : String) (h : check_9f542fa7761f_22.items[k]? = some s) :
    (review check_9f542fa7761f_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9f542fa7761f_22 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_9f542fa7761f_22 e k s h, applicable check_9f542fa7761f_22 e k s h⟩
example : probes check_9f542fa7761f_22 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第二十三条（节选）　投标人不得有下列弄虚作假的行为：（一）利用伪造、变造或者无效的资质证书、印鉴参加投标的；（二）伪造或者虚报业绩的；（三）伪造项目负责人或者主要技术人员简历、劳动关系证明，或者中标后无正当理由不按承诺配备项目负责人或者主要技术人员的；（四）伪造或者虚报财务状况的；（五）提交虚假的信用状况信息的；（六）隐瞒招标文件要求提供的信息，或者提供虚假、引人误解的其他信息的；（七）其他弄虚作假的行为。
逐项禁令核对
-/
def check_9f542fa7761f_23 : Rule := ⟨.prohibition, "投标人不得有下列弄虚作假的行为：", ["利用伪造、变造或者无效的资质证书、印鉴参加投标的", "伪造或者虚报业绩的", "伪造项目负责人或者主要技术人员简历、劳动关系证明，或者中标后无正当理由不按承诺配备项目负责人或者主要技术人员的", "伪造或者虚报财务状况的", "提交虚假的信用状况信息的", "隐瞒招标文件要求提供的信息，或者提供虚假、引人误解的其他信息的", "其他弄虚作假的行为"]⟩
theorem rule_9f542fa7761f_23 (e : Evidence) (k : Nat) (s : String) (h : check_9f542fa7761f_23.items[k]? = some s) :
    (review check_9f542fa7761f_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9f542fa7761f_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_9f542fa7761f_23 e k s h, applicable check_9f542fa7761f_23 e k s h⟩
example : probes check_9f542fa7761f_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第二十六条（节选）　开标记录应当如实载明下列内容：（一）招标项目的名称、规模等基本情况；（二）开标时间和地点；（三）参加开标的单位和人员；（四）投标人的名称及其投标报价；（五）其他应当记录的内容。
逐项履行核对
-/
def check_9f542fa7761f_26 : Rule := ⟨.duty, "开标记录应当如实载明下列内容：", ["招标项目的名称、规模等基本情况", "开标时间和地点", "参加开标的单位和人员", "投标人的名称及其投标报价", "其他应当记录的内容"]⟩
theorem rule_9f542fa7761f_26 (e : Evidence) (k : Nat) (s : String) (h : check_9f542fa7761f_26.items[k]? = some s) :
    (review check_9f542fa7761f_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9f542fa7761f_26 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9f542fa7761f_26 e k s h, applicable check_9f542fa7761f_26 e k s h⟩
example : probes check_9f542fa7761f_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第三十一条（节选）　无线电管理机构在监督检查中有权采取下列措施：（一）现场检查、取证；（二）要求被检单位和个人提供有关材料和文件；（三）询问当事人和证人，并进行记录；（四）经无线电管理机构负责人批准，查封或者扣押无线电发射设备。
逐项权利核对
-/
def check_aeea00442006_31 : Rule := ⟨.right, "无线电管理机构在监督检查中有权采取下列措施：", ["现场检查、取证", "要求被检单位和个人提供有关材料和文件", "询问当事人和证人，并进行记录", "经无线电管理机构负责人批准，查封或者扣押无线电发射设备"]⟩
theorem rule_aeea00442006_31 (e : Evidence) (k : Nat) (s : String) (h : check_aeea00442006_31.items[k]? = some s) :
    (review check_aeea00442006_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_aeea00442006_31 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_aeea00442006_31 e k s h, applicable check_aeea00442006_31 e k s h⟩
example : probes check_aeea00442006_31 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第八条（节选）　法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：（一）法律咨询；（二）代拟法律文书；（三）刑事辩护与代理；（四）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理；（五）值班律师法律帮助；（六）劳动争议调解与仲裁代理；（七）法律、法规、规章规定的其他形式。
逐项权限核对
-/
def check_88ed7bdd31cf_8 : Rule := ⟨.option, "法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：", ["法律咨询", "代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理", "值班律师法律帮助", "劳动争议调解与仲裁代理", "法律、法规、规章规定的其他形式"]⟩
theorem rule_88ed7bdd31cf_8 (e : Evidence) (k : Nat) (s : String) (h : check_88ed7bdd31cf_8.items[k]? = some s) :
    (review check_88ed7bdd31cf_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_88ed7bdd31cf_8 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_88ed7bdd31cf_8 e k s h, applicable check_88ed7bdd31cf_8 e k s h⟩
example : probes check_88ed7bdd31cf_8 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第十五条（节选）　昆明市人民政府、曲靖市人民政府、昭通市人民政府履行下列保护管理职责：（一）宣传贯彻执行有关法律、法规；（二）编制本行政区域内牛栏江流域水污染防治、水资源保护等专项规划；（三）落实牛栏江流域保护目标责任制，保证出境断面水质达标；（四）制定本行政区域内牛栏江流域保护措施和方案，并组织实施；（五）组织制定并实施本行政区域内牛栏江流域突发水污染事件的应急预案；（六）监督检查本行政区域内牛栏江流域重点水污染物排放总量指标控制情况；（七）督促本市有关县（市、区）人民政府和有关部门做好牛栏江流域的保护工作；（八）依法履行有关牛栏江流域保护的其他职责。
逐项分工核对
-/
def check_2acda9c27ecf_15 : Rule := ⟨.responsibility, "昆明市人民政府、曲靖市人民政府、昭通市人民政府履行下列保护管理职责：", ["宣传贯彻执行有关法律、法规", "编制本行政区域内牛栏江流域水污染防治、水资源保护等专项规划", "落实牛栏江流域保护目标责任制，保证出境断面水质达标", "制定本行政区域内牛栏江流域保护措施和方案，并组织实施", "组织制定并实施本行政区域内牛栏江流域突发水污染事件的应急预案", "监督检查本行政区域内牛栏江流域重点水污染物排放总量指标控制情况", "督促本市有关县（市、区）人民政府和有关部门做好牛栏江流域的保护工作", "依法履行有关牛栏江流域保护的其他职责"]⟩
theorem rule_2acda9c27ecf_15 (e : Evidence) (k : Nat) (s : String) (h : check_2acda9c27ecf_15.items[k]? = some s) :
    (review check_2acda9c27ecf_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2acda9c27ecf_15 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_2acda9c27ecf_15 e k s h, applicable check_2acda9c27ecf_15 e k s h⟩
example : probes check_2acda9c27ecf_15 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第十二条（节选）　电力设施产权人履行下列电力设施保护的职责：（一）执行电力设施保护的法律、法规、规章；（二）制订并实施本单位电力设施保护规划和措施；（三）设立本单位电力设施保护的专门机构或者配备专职人员，做好电力设施保护工作；（四）依法设立电力设施保护标志；（五）配合有关部门建立群众护线组织；（六）配合政府和有关部门表彰、奖励在电力设施保护工作中取得显著成绩的单位和个人。
逐项分工核对
-/
def check_b5cedd6ce132_12 : Rule := ⟨.responsibility, "电力设施产权人履行下列电力设施保护的职责：", ["执行电力设施保护的法律、法规、规章", "制订并实施本单位电力设施保护规划和措施", "设立本单位电力设施保护的专门机构或者配备专职人员，做好电力设施保护工作", "依法设立电力设施保护标志", "配合有关部门建立群众护线组织", "配合政府和有关部门表彰、奖励在电力设施保护工作中取得显著成绩的单位和个人"]⟩
theorem rule_b5cedd6ce132_12 (e : Evidence) (k : Nat) (s : String) (h : check_b5cedd6ce132_12.items[k]? = some s) :
    (review check_b5cedd6ce132_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b5cedd6ce132_12 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_b5cedd6ce132_12 e k s h, applicable check_b5cedd6ce132_12 e k s h⟩
example : probes check_b5cedd6ce132_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第二十七条（节选）　禁止任何单位和个人从事下列危害电力设施建设的行为：（一）非法侵占电力设施建设项目依法征用的土地和依法取得的通道和走廊；（二）涂改、移动、损害、拔除电力设施建设的测量标桩和标记；（三）破坏、封堵施工道路，截断施工水源或者电源；（四）冲击、扰乱电力设施建设工地的生产秩序；（五）其他危害电力设施建设的活动。
逐项禁令核对
-/
def check_b5cedd6ce132_27 : Rule := ⟨.prohibition, "禁止任何单位和个人从事下列危害电力设施建设的行为：", ["非法侵占电力设施建设项目依法征用的土地和依法取得的通道和走廊", "涂改、移动、损害、拔除电力设施建设的测量标桩和标记", "破坏、封堵施工道路，截断施工水源或者电源", "冲击、扰乱电力设施建设工地的生产秩序", "其他危害电力设施建设的活动"]⟩
theorem rule_b5cedd6ce132_27 (e : Evidence) (k : Nat) (s : String) (h : check_b5cedd6ce132_27.items[k]? = some s) :
    (review check_b5cedd6ce132_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b5cedd6ce132_27 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_b5cedd6ce132_27 e k s h, applicable check_b5cedd6ce132_27 e k s h⟩
example : probes check_b5cedd6ce132_27 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第四条（节选）　矛盾纠纷多元化解工作应当公平、公正、高效，遵循下列原则：（一）尊重当事人意愿；（二）和解、调解优先；（三）预防与化解相结合；（四）不违背法律法规、国家政策和公序良俗。
逐项履行核对
-/
def check_107e7062defb_4 : Rule := ⟨.duty, "矛盾纠纷多元化解工作应当公平、公正、高效，遵循下列原则：", ["尊重当事人意愿", "和解、调解优先", "预防与化解相结合", "不违背法律法规、国家政策和公序良俗"]⟩
theorem rule_107e7062defb_4 (e : Evidence) (k : Nat) (s : String) (h : check_107e7062defb_4.items[k]? = some s) :
    (review check_107e7062defb_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_107e7062defb_4 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_107e7062defb_4 e k s h, applicable check_107e7062defb_4 e k s h⟩
example : probes check_107e7062defb_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第二十六条（节选）　当事人可以依法自主选择下列矛盾纠纷化解途径：（一）协商和解；（二）人民调解、行业性专业性调解、商事调解组织或者其他具有调解职能的组织和个人调解；（三）行政调解、行政裁决、行政复议以及其他行政机关处理矛盾纠纷的方式；（四）公证；（五）仲裁；（六）诉讼；（七）当事人达成的其他调处方式；（八）法律、行政法规规定的其他途径。
逐项权限核对
-/
def check_107e7062defb_26 : Rule := ⟨.option, "当事人可以依法自主选择下列矛盾纠纷化解途径：", ["协商和解", "人民调解、行业性专业性调解、商事调解组织或者其他具有调解职能的组织和个人调解", "行政调解、行政裁决、行政复议以及其他行政机关处理矛盾纠纷的方式", "公证", "仲裁", "诉讼", "当事人达成的其他调处方式", "法律、行政法规规定的其他途径"]⟩
theorem rule_107e7062defb_26 (e : Evidence) (k : Nat) (s : String) (h : check_107e7062defb_26.items[k]? = some s) :
    (review check_107e7062defb_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_107e7062defb_26 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_107e7062defb_26 e k s h, applicable check_107e7062defb_26 e k s h⟩
example : probes check_107e7062defb_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第二十五条（节选）　禁止任何单位和个人以社会科学普及为名从事下列活动：（一）宣传反科学、伪科学的内容和邪教；（二）危害国家安全，破坏民族团结、宗教和谐，损害社会公共利益；（三）宣传极端宗教思想；（四）歪曲、丑化、亵渎、否定英雄烈士事迹和精神；（五）散布包含性别、地域、民族、种族、宗教等歧视内容或者其他违背社会公德言论；（六）扰乱社会秩序或者骗取钱财；（七）法律法规禁止的其他行为。
逐项禁令核对
-/
def check_60ebaf5d7016_25 : Rule := ⟨.prohibition, "禁止任何单位和个人以社会科学普及为名从事下列活动：", ["宣传反科学、伪科学的内容和邪教", "危害国家安全，破坏民族团结、宗教和谐，损害社会公共利益", "宣传极端宗教思想", "歪曲、丑化、亵渎、否定英雄烈士事迹和精神", "散布包含性别、地域、民族、种族、宗教等歧视内容或者其他违背社会公德言论", "扰乱社会秩序或者骗取钱财", "法律法规禁止的其他行为"]⟩
theorem rule_60ebaf5d7016_25 (e : Evidence) (k : Nat) (s : String) (h : check_60ebaf5d7016_25.items[k]? = some s) :
    (review check_60ebaf5d7016_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_60ebaf5d7016_25 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_60ebaf5d7016_25 e k s h, applicable check_60ebaf5d7016_25 e k s h⟩
example : probes check_60ebaf5d7016_25 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第十三条（节选）　纳西族东巴文化代表性项目的代表性传承人和纳西族东巴文化代表性项目的保护单位享有下列权利：（一）开展传艺、讲学以及表演、展示、艺术创作、学术研究活动；（二）向他人有偿提供其掌握和拥有的知识、技艺以及相关的原始资料、实物、建筑物和场所；（三）开展传承活动有经济困难的，可以申请传承活动相关项目资助。
逐项权利核对
-/
def check_74fbb3b67dc7_13 : Rule := ⟨.right, "纳西族东巴文化代表性项目的代表性传承人和纳西族东巴文化代表性项目的保护单位享有下列权利：", ["开展传艺、讲学以及表演、展示、艺术创作、学术研究活动", "向他人有偿提供其掌握和拥有的知识、技艺以及相关的原始资料、实物、建筑物和场所", "开展传承活动有经济困难的，可以申请传承活动相关项目资助"]⟩
theorem rule_74fbb3b67dc7_13 (e : Evidence) (k : Nat) (s : String) (h : check_74fbb3b67dc7_13.items[k]? = some s) :
    (review check_74fbb3b67dc7_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_74fbb3b67dc7_13 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_74fbb3b67dc7_13 e k s h, applicable check_74fbb3b67dc7_13 e k s h⟩
example : probes check_74fbb3b67dc7_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第三十六条（节选）　乡（镇）人民政府、街道办事处和民政等部门应当依托城乡社区居家养老服务机构以及其他社会专业机构，为失能老年人的家庭提供下列服务：（一）临时或者短期托养照顾失能老年人;（二）为家庭照顾者提供生活照料、生活护理等技能培训；（三）辅助器具租赁。
逐项履行核对
-/
def check_7f478852bd49_36 : Rule := ⟨.duty, "乡（镇）人民政府、街道办事处和民政等部门应当依托城乡社区居家养老服务机构以及其他社会专业机构，为失能老年人的家庭提供下列服务：", ["临时或者短期托养照顾失能老年人", "为家庭照顾者提供生活照料、生活护理等技能培训", "辅助器具租赁"]⟩
theorem rule_7f478852bd49_36 (e : Evidence) (k : Nat) (s : String) (h : check_7f478852bd49_36.items[k]? = some s) :
    (review check_7f478852bd49_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7f478852bd49_36 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7f478852bd49_36 e k s h, applicable check_7f478852bd49_36 e k s h⟩
example : probes check_7f478852bd49_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第十一条（节选）　职工代表享有下列权利：（一）参加职工代表大会，有选举权、被选举权和表决权；（二）对本单位涉及职工合法权益的事项有知情权和建议权；（三）参加职工代表大会及其工作机构组织的活动，闭会期间对本单位执行职工代表大会决议和落实提案情况进行监督；（四）参加职工代表大会及其工作机构组织的活动，其工资和福利待遇不受影响。
逐项权利核对
-/
def check_70e25de10976_11 : Rule := ⟨.right, "职工代表享有下列权利：", ["参加职工代表大会，有选举权、被选举权和表决权", "对本单位涉及职工合法权益的事项有知情权和建议权", "参加职工代表大会及其工作机构组织的活动，闭会期间对本单位执行职工代表大会决议和落实提案情况进行监督", "参加职工代表大会及其工作机构组织的活动，其工资和福利待遇不受影响"]⟩
theorem rule_70e25de10976_11 (e : Evidence) (k : Nat) (s : String) (h : check_70e25de10976_11.items[k]? = some s) :
    (review check_70e25de10976_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_70e25de10976_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_70e25de10976_11 e k s h, applicable check_70e25de10976_11 e k s h⟩
example : probes check_70e25de10976_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第三十条（节选）　禁止用人单位及其管理人员有下列侵犯职工人身权利的行为：（一）拘禁、变相拘禁的方式剥夺、限制职工人身自由；（二）暴力、威胁或者其他手段强迫职工劳动；（三）殴打、侮辱、体罚职工；（四）非法搜查职工的身体；（五）其他侵犯职工人身权利的行为。
逐项禁令核对
-/
def check_64f566872831_30 : Rule := ⟨.prohibition, "禁止用人单位及其管理人员有下列侵犯职工人身权利的行为：", ["拘禁、变相拘禁的方式剥夺、限制职工人身自由", "暴力、威胁或者其他手段强迫职工劳动", "殴打、侮辱、体罚职工", "非法搜查职工的身体", "其他侵犯职工人身权利的行为"]⟩
theorem rule_64f566872831_30 (e : Evidence) (k : Nat) (s : String) (h : check_64f566872831_30.items[k]? = some s) :
    (review check_64f566872831_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_64f566872831_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_64f566872831_30 e k s h, applicable check_64f566872831_30 e k s h⟩
example : probes check_64f566872831_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第七条（节选）　成立行业协会，应当符合下列条件:（一）有30个以上从事相同、相关行业的经济组织和个人申请入会；（二）发起人应当是依法取得营业执照、近两年内无违法违规经营记录的经济组织；（三）有规范的名称、章程、组织机构及与其开展活动相适应的专职工作人员；（四）有固定的住所；（五）有合法的资产和经费来源，在省登记管理机关登记的行业协会注册资金不少于30万元，在州（市）登记管理机关登记的行业协会注册资金不少于10万元，在县（市、区）登记管理机关登记的行业协会注册资金不少于3万元。
逐项履行核对
-/
def check_a92ef30ec1ab_7 : Rule := ⟨.duty, "成立行业协会，应当符合下列条件:", ["有30个以上从事相同、相关行业的经济组织和个人申请入会", "发起人应当是依法取得营业执照、近两年内无违法违规经营记录的经济组织", "有规范的名称、章程、组织机构及与其开展活动相适应的专职工作人员", "有固定的住所", "有合法的资产和经费来源，在省登记管理机关登记的行业协会注册资金不少于30万元，在州（市）登记管理机关登记的行业协会注册资金不少于10万元，在县（市、区）登记管理机关登记的行业协会注册资金不少于3万元"]⟩
theorem rule_a92ef30ec1ab_7 (e : Evidence) (k : Nat) (s : String) (h : check_a92ef30ec1ab_7.items[k]? = some s) :
    (review check_a92ef30ec1ab_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a92ef30ec1ab_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a92ef30ec1ab_7 e k s h, applicable check_a92ef30ec1ab_7 e k s h⟩
example : probes check_a92ef30ec1ab_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第十一条（节选）　行业协会的登记应当包括下列事项:（一）名称；（二）住所；（三）法定代表人；（四）注册资金；（五）业务范围；（六）活动地域。
逐项履行核对
-/
def check_a92ef30ec1ab_11 : Rule := ⟨.duty, "行业协会的登记应当包括下列事项:", ["名称", "住所", "法定代表人", "注册资金", "业务范围", "活动地域"]⟩
theorem rule_a92ef30ec1ab_11 (e : Evidence) (k : Nat) (s : String) (h : check_a92ef30ec1ab_11.items[k]? = some s) :
    (review check_a92ef30ec1ab_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a92ef30ec1ab_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a92ef30ec1ab_11 e k s h, applicable check_a92ef30ec1ab_11 e k s h⟩
example : probes check_a92ef30ec1ab_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第十三条（节选）　行业协会的章程应当载明下列事项:（一）名称、宗旨；（二）业务范围和活动地域；（三）会员资格及权利义务、会费缴纳标准及入会、退会程序；（四）组织机构及其产生办法、职权、议事规则；（五）负责人的条件和产生、职权、任期、罢免办法；（六）财务预算、决算、清算等资产管理办法；（七）章程的修改程序；（八）设立分支机构、代表机构的办法；（九）协会变更、注销或者注销后资产的处理办法；（十）应当由章程规定的其他事项。
逐项履行核对
-/
def check_a92ef30ec1ab_13 : Rule := ⟨.duty, "行业协会的章程应当载明下列事项:", ["名称、宗旨", "业务范围和活动地域", "会员资格及权利义务、会费缴纳标准及入会、退会程序", "组织机构及其产生办法、职权、议事规则", "负责人的条件和产生、职权、任期、罢免办法", "财务预算、决算、清算等资产管理办法", "章程的修改程序", "设立分支机构、代表机构的办法", "协会变更、注销或者注销后资产的处理办法", "应当由章程规定的其他事项"]⟩
theorem rule_a92ef30ec1ab_13 (e : Evidence) (k : Nat) (s : String) (h : check_a92ef30ec1ab_13.items[k]? = some s) :
    (review check_a92ef30ec1ab_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a92ef30ec1ab_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a92ef30ec1ab_13 e k s h, applicable check_a92ef30ec1ab_13 e k s h⟩
example : probes check_a92ef30ec1ab_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第二十八条（节选）　行业协会会长、副会长应当具备下列条件:（一）遵守国家的法律、法规，未受过剥夺政治权利的刑事处罚；（二）有从事本行业3年以上经历，熟悉行业情况，在行业内有良好声誉。
逐项履行核对
-/
def check_a92ef30ec1ab_28 : Rule := ⟨.duty, "行业协会会长、副会长应当具备下列条件:", ["遵守国家的法律、法规，未受过剥夺政治权利的刑事处罚", "有从事本行业3年以上经历，熟悉行业情况，在行业内有良好声誉"]⟩
theorem rule_a92ef30ec1ab_28 (e : Evidence) (k : Nat) (s : String) (h : check_a92ef30ec1ab_28.items[k]? = some s) :
    (review check_a92ef30ec1ab_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a92ef30ec1ab_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a92ef30ec1ab_28 e k s h, applicable check_a92ef30ec1ab_28 e k s h⟩
example : probes check_a92ef30ec1ab_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第三十条（节选）　行业协会可以从事下列活动:（一）制定行业自律公约，促进会员诚信经营，维护会员和行业公平竞争；（二）组织市场开拓，发布行业信息，创办专业刊物和网站，开展行业调查、评估论证、培训、交流、咨询、展览展销活动；（三）参与行业发展政策、行业标准的制定，提供决策论证咨询；（四）协调会员之间、会员与非会员以及消费者之间涉及经营活动的争议，参与纠纷的调解处理、应诉或者申诉；（五）代表行业内相关经济组织提出反倾销调查、反补贴调查或者提出采取救济措施的申请，协助政府有关部门完成相关调查，组织协调行业企业参与诉讼活动；（六）参与行业性集体谈判，提出涉及会员和行业利益的意见和建议；（七）政府职能部门授权、委托的其他事项。
逐项权限核对
-/
def check_a92ef30ec1ab_30 : Rule := ⟨.option, "行业协会可以从事下列活动:", ["制定行业自律公约，促进会员诚信经营，维护会员和行业公平竞争", "组织市场开拓，发布行业信息，创办专业刊物和网站，开展行业调查、评估论证、培训、交流、咨询、展览展销活动", "参与行业发展政策、行业标准的制定，提供决策论证咨询", "协调会员之间、会员与非会员以及消费者之间涉及经营活动的争议，参与纠纷的调解处理、应诉或者申诉", "代表行业内相关经济组织提出反倾销调查、反补贴调查或者提出采取救济措施的申请，协助政府有关部门完成相关调查，组织协调行业企业参与诉讼活动", "参与行业性集体谈判，提出涉及会员和行业利益的意见和建议", "政府职能部门授权、委托的其他事项"]⟩
theorem rule_a92ef30ec1ab_30 (e : Evidence) (k : Nat) (s : String) (h : check_a92ef30ec1ab_30.items[k]? = some s) :
    (review check_a92ef30ec1ab_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a92ef30ec1ab_30 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_a92ef30ec1ab_30 e k s h, applicable check_a92ef30ec1ab_30 e k s h⟩
example : probes check_a92ef30ec1ab_30 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第三十一条（节选）　行业协会不得有下列行为:（一）强制或者变相强制入会；（二）从事营利性经营活动；（三）利用制定行业规则或者其他方式垄断市场，妨碍公平竞争，损害消费者、非会员的合法权益或者社会公共利益；（四）采取维持价格、限制产量、市场分割等方式限制会员开展正当的经营活动；（五）在会员之间实施不公平待遇或者对非会员实施歧视性待遇；（六）向社会募集资金；（七）未经法律、法规授权或者行政委托行使公共行政管理职能；（八）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_a92ef30ec1ab_31 : Rule := ⟨.prohibition, "行业协会不得有下列行为:", ["强制或者变相强制入会", "从事营利性经营活动", "利用制定行业规则或者其他方式垄断市场，妨碍公平竞争，损害消费者、非会员的合法权益或者社会公共利益", "采取维持价格、限制产量、市场分割等方式限制会员开展正当的经营活动", "在会员之间实施不公平待遇或者对非会员实施歧视性待遇", "向社会募集资金", "未经法律、法规授权或者行政委托行使公共行政管理职能", "法律、法规禁止的其他行为"]⟩
theorem rule_a92ef30ec1ab_31 (e : Evidence) (k : Nat) (s : String) (h : check_a92ef30ec1ab_31.items[k]? = some s) :
    (review check_a92ef30ec1ab_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a92ef30ec1ab_31 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a92ef30ec1ab_31 e k s h, applicable check_a92ef30ec1ab_31 e k s h⟩
example : probes check_a92ef30ec1ab_31 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第三十八条（节选）　县级以上人民政府行业管理部门和其他有关部门对行业协会履行下列监督管理职责:（一）制定行业协会在本行业的活动指南，引导有关的活动；（二）向登记管理机关通报行业协会在本行业的活动，协助查处违法行为。
逐项分工核对
-/
def check_a92ef30ec1ab_38 : Rule := ⟨.responsibility, "县级以上人民政府行业管理部门和其他有关部门对行业协会履行下列监督管理职责:", ["制定行业协会在本行业的活动指南，引导有关的活动", "向登记管理机关通报行业协会在本行业的活动，协助查处违法行为"]⟩
theorem rule_a92ef30ec1ab_38 (e : Evidence) (k : Nat) (s : String) (h : check_a92ef30ec1ab_38.items[k]? = some s) :
    (review check_a92ef30ec1ab_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a92ef30ec1ab_38 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_a92ef30ec1ab_38 e k s h, applicable check_a92ef30ec1ab_38 e k s h⟩
example : probes check_a92ef30ec1ab_38 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement

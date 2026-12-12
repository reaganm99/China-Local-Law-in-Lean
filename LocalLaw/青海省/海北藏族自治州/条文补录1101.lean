import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第八条（节选）　州、县人民政府应当建立健全政府主导、企业和社会参与、市场化运作、可持续的生态保护补偿机制，落实生态保护补偿资金。
并列两项任务
-/
def check_5f7d6001e15f_8 : Rule := ⟨"州、县人民政府", "建立健全政府主导、企业和社会参与、市场化运作、可持续的生态保护补偿机制", "落实生态保护补偿资金", []⟩
theorem rule_5f7d6001e15f_8 (x : Record) :
    review check_5f7d6001e15f_8 x = .missing ↔ gap check_5f7d6001e15f_8 x :=
  missing_iff check_5f7d6001e15f_8 x
example : tests check_5f7d6001e15f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第二十条（节选）　州、县人民政府应当建立雪山冰川冻土保护制度，加强祁连山冰川冻土、八一冰川、岗什卡雪峰等水源涵养型国家重点生态功能区的自然生态环境保护。
并列两项任务
-/
def check_5f7d6001e15f_20 : Rule := ⟨"州、县人民政府", "建立雪山冰川冻土保护制度", "加强祁连山冰川冻土、八一冰川、岗什卡雪峰等水源涵养型国家重点生态功能区的自然生态环境保护", []⟩
theorem rule_5f7d6001e15f_20 (x : Record) :
    review check_5f7d6001e15f_20 x = .missing ↔ gap check_5f7d6001e15f_20 x :=
  missing_iff check_5f7d6001e15f_20 x
example : tests check_5f7d6001e15f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第二十九条（节选）　州、县人民政府林业和草原主管部门应当建立和完善野生动植物就地保护和迁地保护机制，加强雪豹、普氏原羚、黑颈鹤等珍稀濒危野生动物和唐古红景天、水母雪兔子、羽叶点地梅等珍稀野生植物保护，开展极小种群物种抢救性保护。
并列三项任务
-/
def check_5f7d6001e15f_29 : Rule := ⟨"州、县人民政府林业和草原主管部门", "建立和完善野生动植物就地保护和迁地保护机制", "加强雪豹、普氏原羚、黑颈鹤等珍稀濒危野生动物和唐古红景天、水母雪兔子、羽叶点地梅等珍稀野生植物保护", ["开展极小种群物种抢救性保护"]⟩
theorem rule_5f7d6001e15f_29 (x : Record) :
    review check_5f7d6001e15f_29 x = .missing ↔ gap check_5f7d6001e15f_29 x :=
  missing_iff check_5f7d6001e15f_29 x
example : tests check_5f7d6001e15f_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第三十一条（节选）　州、县人民政府林业和草原、农牧和科技主管部门应当加强对外来入侵物种的防范和应对，建立外来入侵物种普查和监测预警机制；
并列两项任务
-/
def check_5f7d6001e15f_31 : Rule := ⟨"州、县人民政府林业和草原、农牧和科技主管部门", "加强对外来入侵物种的防范和应对", "建立外来入侵物种普查和监测预警机制", []⟩
theorem rule_5f7d6001e15f_31 (x : Record) :
    review check_5f7d6001e15f_31 x = .missing ↔ gap check_5f7d6001e15f_31 x :=
  missing_iff check_5f7d6001e15f_31 x
example : tests check_5f7d6001e15f_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第三十三条（节选）　州、县人民政府应当建立应对气候变化协调机制，统筹推进应对气候变化与生态保护修复工作，构建现代化气候治理体系。
并列三项任务
-/
def check_5f7d6001e15f_33 : Rule := ⟨"州、县人民政府", "建立应对气候变化协调机制", "统筹推进应对气候变化与生态保护修复工作", ["构建现代化气候治理体系"]⟩
theorem rule_5f7d6001e15f_33 (x : Record) :
    review check_5f7d6001e15f_33 x = .missing ↔ gap check_5f7d6001e15f_33 x :=
  missing_iff check_5f7d6001e15f_33 x
example : tests check_5f7d6001e15f_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第三十六条（节选）　州、县人民政府应当鼓励和支持开展森林、草原、土壤、湿地、冰川、冻土等固碳增汇计量监测方法学、关键技术和实施途径研究，探索碳汇投融资机制，发展碳汇产业。
并列三项任务
-/
def check_5f7d6001e15f_36 : Rule := ⟨"州、县人民政府", "鼓励和支持开展森林、草原、土壤、湿地、冰川、冻土等固碳增汇计量监测方法学、关键技术和实施途径研究", "探索碳汇投融资机制", ["发展碳汇产业"]⟩
theorem rule_5f7d6001e15f_36 (x : Record) :
    review check_5f7d6001e15f_36 x = .missing ↔ gap check_5f7d6001e15f_36 x :=
  missing_iff check_5f7d6001e15f_36 x
example : tests check_5f7d6001e15f_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第三十九条（节选）　州、县人民政府应当建立本行政区域生态环境保护与修复监测体系和信息共享平台，实施数据信息共享和实时监测，并接受社会监督。
并列三项任务
-/
def check_5f7d6001e15f_39 : Rule := ⟨"州、县人民政府", "建立本行政区域生态环境保护与修复监测体系和信息共享平台", "实施数据信息共享和实时监测", ["并接受社会监督"]⟩
theorem rule_5f7d6001e15f_39 (x : Record) :
    review check_5f7d6001e15f_39 x = .missing ↔ gap check_5f7d6001e15f_39 x :=
  missing_iff check_5f7d6001e15f_39 x
example : tests check_5f7d6001e15f_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第四十一条（节选）　州、县人民政府应当加强生态保护执法能力建设，建立健全执法协同联动机制，提高执法科技化、信息化水平。
并列三项任务
-/
def check_5f7d6001e15f_41 : Rule := ⟨"州、县人民政府", "加强生态保护执法能力建设", "建立健全执法协同联动机制", ["提高执法科技化、信息化水平"]⟩
theorem rule_5f7d6001e15f_41 (x : Record) :
    review check_5f7d6001e15f_41 x = .missing ↔ gap check_5f7d6001e15f_41 x :=
  missing_iff check_5f7d6001e15f_41 x
example : tests check_5f7d6001e15f_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第四十三条（节选）　州、县人民政府应当建立生态环境违法行为举报奖励制度，鼓励社会各界依法参与和监督生态环境保护工作。
并列两项任务
-/
def check_5f7d6001e15f_43 : Rule := ⟨"州、县人民政府", "建立生态环境违法行为举报奖励制度", "鼓励社会各界依法参与和监督生态环境保护工作", []⟩
theorem rule_5f7d6001e15f_43 (x : Record) :
    review check_5f7d6001e15f_43 x = .missing ↔ gap check_5f7d6001e15f_43 x :=
  missing_iff check_5f7d6001e15f_43 x
example : tests check_5f7d6001e15f_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第九条（节选）　自治州、县人民政府应当完善公共安全保障机制，加强安全生产、公共卫生、食品药品、防灾减灾、应急管理等公共安全领域的宣传教育和风险防控。
并列两项任务
-/
def check_70dc30a3bc9b_9 : Rule := ⟨"自治州、县人民政府", "完善公共安全保障机制", "加强安全生产、公共卫生、食品药品、防灾减灾、应急管理等公共安全领域的宣传教育和风险防控", []⟩
theorem rule_70dc30a3bc9b_9 (x : Record) :
    review check_70dc30a3bc9b_9 x = .missing ↔ gap check_70dc30a3bc9b_9 x :=
  missing_iff check_70dc30a3bc9b_9 x
example : tests check_70dc30a3bc9b_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第十条（节选）　自治州、县人民政府应当加强公共安全监测预警系统建设，建立公共安全风险综合监测预警平台，完善信息共享、指挥调度、协同处置机制。
并列三项任务
-/
def check_70dc30a3bc9b_10 : Rule := ⟨"自治州、县人民政府", "加强公共安全监测预警系统建设", "建立公共安全风险综合监测预警平台", ["完善信息共享、指挥调度、协同处置机制"]⟩
theorem rule_70dc30a3bc9b_10 (x : Record) :
    review check_70dc30a3bc9b_10 x = .missing ↔ gap check_70dc30a3bc9b_10 x :=
  missing_iff check_70dc30a3bc9b_10 x
example : tests check_70dc30a3bc9b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第十一条（节选）　自治州、县人民政府应当履行公共安全属地责任，建立统一指挥、多部门协同的应急管理体制，加强应急队伍和社会救援力量建设，落实应急处置措施，防范和化解公共安全风险。
并列五项任务
-/
def check_70dc30a3bc9b_11 : Rule := ⟨"自治州、县人民政府", "履行公共安全属地责任", "建立统一指挥、多部门协同的应急管理体制", ["加强应急队伍和社会救援力量建设", "落实应急处置措施", "防范和化解公共安全风险"]⟩
theorem rule_70dc30a3bc9b_11 (x : Record) :
    review check_70dc30a3bc9b_11 x = .missing ↔ gap check_70dc30a3bc9b_11 x :=
  missing_iff check_70dc30a3bc9b_11 x
example : tests check_70dc30a3bc9b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第十三条（节选）　公安、交通运输部门应当加强道路交通安全法治宣传、交通秩序管理和安全隐患排查，保障运输安全。
并列两项任务
-/
def check_70dc30a3bc9b_13 : Rule := ⟨"公安、交通运输部门", "加强道路交通安全法治宣传、交通秩序管理和安全隐患排查", "保障运输安全", []⟩
theorem rule_70dc30a3bc9b_13 (x : Record) :
    review check_70dc30a3bc9b_13 x = .missing ↔ gap check_70dc30a3bc9b_13 x :=
  missing_iff check_70dc30a3bc9b_13 x
example : tests check_70dc30a3bc9b_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第十五条（节选）　自治州、县人民政府应当督促地方金融监督管理机构建立健全金融风险防范和处置工作机制，运用现代信息技术手段，加强金融风险的监测和预警。
并列三项任务
-/
def check_70dc30a3bc9b_15 : Rule := ⟨"自治州、县人民政府", "督促地方金融监督管理机构建立健全金融风险防范和处置工作机制", "运用现代信息技术手段", ["加强金融风险的监测和预警"]⟩
theorem rule_70dc30a3bc9b_15 (x : Record) :
    review check_70dc30a3bc9b_15 x = .missing ↔ gap check_70dc30a3bc9b_15 x :=
  missing_iff check_70dc30a3bc9b_15 x
example : tests check_70dc30a3bc9b_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第十六条（节选）　自治州、县人民政府应当建立健全统一指挥、反应灵敏、上下联动的应急指挥体系，完善自然灾害、事故灾难、公共卫生等突发事件应急处置机制，建立综合性应急救援队伍，加强应急物资储备。
并列四项任务
-/
def check_70dc30a3bc9b_16 : Rule := ⟨"自治州、县人民政府", "建立健全统一指挥、反应灵敏、上下联动的应急指挥体系", "完善自然灾害、事故灾难、公共卫生等突发事件应急处置机制", ["建立综合性应急救援队伍", "加强应急物资储备"]⟩
theorem rule_70dc30a3bc9b_16 (x : Record) :
    review check_70dc30a3bc9b_16 x = .missing ↔ gap check_70dc30a3bc9b_16 x :=
  missing_iff check_70dc30a3bc9b_16 x
example : tests check_70dc30a3bc9b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第二十六条（节选）　自治州、县人民政府应当建立健全社会矛盾纠纷多元预防调处化解机制，促进人民调解、行政调解、司法调解有机衔接，统筹调解、仲裁、诉讼、信访、法律援助、司法救助、心理服务等资源，推动矛盾纠纷源头预防、前端化解、实质解纷。
并列四项任务
-/
def check_70dc30a3bc9b_26 : Rule := ⟨"自治州、县人民政府", "建立健全社会矛盾纠纷多元预防调处化解机制", "促进人民调解、行政调解、司法调解有机衔接", ["统筹调解、仲裁、诉讼、信访、法律援助、司法救助、心理服务等资源", "推动矛盾纠纷源头预防、前端化解、实质解纷"]⟩
theorem rule_70dc30a3bc9b_26 (x : Record) :
    review check_70dc30a3bc9b_26 x = .missing ↔ gap check_70dc30a3bc9b_26 x :=
  missing_iff check_70dc30a3bc9b_26 x
example : tests check_70dc30a3bc9b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第三十二条（节选）　自治州、县、乡（镇）人民政府应当加强公共法律服务体系建设，加强与矛盾纠纷调处化解平台衔接、融合，发挥基层普法工作队伍在法律法规宣传化解矛盾纠纷、参与社会治理工作中的示范引领作用。
并列三项任务
-/
def check_70dc30a3bc9b_32 : Rule := ⟨"自治州、县、乡（镇）人民政府", "加强公共法律服务体系建设", "加强与矛盾纠纷调处化解平台衔接、融合", ["发挥基层普法工作队伍在法律法规宣传化解矛盾纠纷、参与社会治理工作中的示范引领作用"]⟩
theorem rule_70dc30a3bc9b_32 (x : Record) :
    review check_70dc30a3bc9b_32 x = .missing ↔ gap check_70dc30a3bc9b_32 x :=
  missing_iff check_70dc30a3bc9b_32 x
example : tests check_70dc30a3bc9b_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

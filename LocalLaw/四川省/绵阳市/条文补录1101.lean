import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立由公安、城市管理、农业农村、市场监督管理、卫生健康、住房和城乡建设、发展和改革、财政、自然资源、民政等主管部门共同参加的养犬管理工作协调机制，协调解决养犬管理工作中的重大问题。
并列两项任务
-/
def check_f16a70cecd1a_6 : Rule := ⟨"市、县（市、区）人民政府", "建立由公安、城市管理、农业农村、市场监督管理、卫生健康、住房和城乡建设、发展和改革、财政、自然资源、民政等主管部门共同参加的养犬管理工作协调机制", "协调解决养犬管理工作中的重大问题", []⟩
theorem rule_f16a70cecd1a_6 (x : Record) :
    review check_f16a70cecd1a_6 x = .missing ↔ gap check_f16a70cecd1a_6 x :=
  missing_iff check_f16a70cecd1a_6 x
example : tests check_f16a70cecd1a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当加强对历史文化遗址的宣传，提高全社会保护意识。
并列两项任务
-/
def check_c2bddb678f07_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强对历史文化遗址的宣传", "提高全社会保护意识", []⟩
theorem rule_c2bddb678f07_29 (x : Record) :
    review check_c2bddb678f07_29 x = .missing ↔ gap check_c2bddb678f07_29 x :=
  missing_iff check_c2bddb678f07_29 x
example : tests check_c2bddb678f07_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第八条（节选）　公民、法人和其他组织应当遵守法律法规、公序良俗和文明行为规范，积极参与社会公德、职业道德、家庭美德和个人品德建设。
并列两项任务
-/
def check_b44bda08991f_8 : Rule := ⟨"公民、法人和其他组织", "遵守法律法规、公序良俗和文明行为规范", "积极参与社会公德、职业道德、家庭美德和个人品德建设", []⟩
theorem rule_b44bda08991f_8 (x : Record) :
    review check_b44bda08991f_8 x = .missing ↔ gap check_b44bda08991f_8 x :=
  missing_iff check_b44bda08991f_8 x
example : tests check_b44bda08991f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第五条（节选）　市、县（市、区）人民政府应当加大水污染防治的财政投入，创新水污染防治设施建设的投融资模式，引导社会资本参与水污染防治。
并列三项任务
-/
def check_958467b713fd_5 : Rule := ⟨"市、县（市、区）人民政府", "加大水污染防治的财政投入", "创新水污染防治设施建设的投融资模式", ["引导社会资本参与水污染防治"]⟩
theorem rule_958467b713fd_5 (x : Record) :
    review check_958467b713fd_5 x = .missing ↔ gap check_958467b713fd_5 x :=
  missing_iff check_958467b713fd_5 x
example : tests check_958467b713fd_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第三十九条（节选）　市、县（市、区）、乡镇人民政府应当加强农村饮用水水源保护工作，实施农村饮用水安全工程，做好农村饮用水的水源选择、水源地生态环境治理、水质鉴定、监测和卫生防护等工作，改善农村饮用水条件，提高农村饮用水安全保障。
并列五项任务
-/
def check_958467b713fd_39 : Rule := ⟨"市、县（市、区）、乡镇人民政府", "加强农村饮用水水源保护工作", "实施农村饮用水安全工程", ["做好农村饮用水的水源选择、水源地生态环境治理、水质鉴定、监测和卫生防护等工作", "改善农村饮用水条件", "提高农村饮用水安全保障"]⟩
theorem rule_958467b713fd_39 (x : Record) :
    review check_958467b713fd_39 x = .missing ↔ gap check_958467b713fd_39 x :=
  missing_iff check_958467b713fd_39 x
example : tests check_958467b713fd_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立健全海绵城市规划建设管理评估考核制度，定期开展评估考核。
并列两项任务
-/
def check_660871b695af_28 : Rule := ⟨"市、县（市、区）人民政府", "建立健全海绵城市规划建设管理评估考核制度", "定期开展评估考核", []⟩
theorem rule_660871b695af_28 (x : Record) :
    review check_660871b695af_28 x = .missing ↔ gap check_660871b695af_28 x :=
  missing_iff check_660871b695af_28 x
example : tests check_660871b695af_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第四条（节选）　县（市、区）人民政府应当明确街道办事处（乡镇人民政府）承担指导和监督物业管理活动的工作机构和人员，保障工作经费。
并列两项任务
-/
def check_f64256987074_4 : Rule := ⟨"县（市、区）人民政府", "明确街道办事处（乡镇人民政府）承担指导和监督物业管理活动的工作机构和人员", "保障工作经费", []⟩
theorem rule_f64256987074_4 (x : Record) :
    review check_f64256987074_4 x = .missing ↔ gap check_f64256987074_4 x :=
  missing_iff check_f64256987074_4 x
example : tests check_f64256987074_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第八条（节选）　业主大会、业主委员会和物业服务人应当支持、配合居（村）民委员会依法履行职责，接受居（村）民委员会的指导和监督。
并列两项任务
-/
def check_f64256987074_8 : Rule := ⟨"业主大会、业主委员会和物业服务人", "支持、配合居（村）民委员会依法履行职责", "接受居（村）民委员会的指导和监督", []⟩
theorem rule_f64256987074_8 (x : Record) :
    review check_f64256987074_8 x = .missing ↔ gap check_f64256987074_8 x :=
  missing_iff check_f64256987074_8 x
example : tests check_f64256987074_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强社区信息化建设，统筹规划和推进智慧社区基础设施、系统平台和应用终端建设，运用互联网、物联网、大数据、人工智能等现代信息技术手段，提高社区治理的智能化水平。
并列四项任务
-/
def check_e431ec3760cc_10 : Rule := ⟨"市、县（市、区）人民政府", "加强社区信息化建设", "统筹规划和推进智慧社区基础设施、系统平台和应用终端建设", ["运用互联网、物联网、大数据、人工智能等现代信息技术手段", "提高社区治理的智能化水平"]⟩
theorem rule_e431ec3760cc_10 (x : Record) :
    review check_e431ec3760cc_10 x = .missing ↔ gap check_e431ec3760cc_10 x :=
  missing_iff check_e431ec3760cc_10 x
example : tests check_e431ec3760cc_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会应当加强法治宣传教育，提高居民法治意识，引导和支持居民理性表达诉求、依法开展活动、维护合法权益。
并列三项任务
-/
def check_e431ec3760cc_12 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会", "加强法治宣传教育", "提高居民法治意识", ["引导和支持居民理性表达诉求、依法开展活动、维护合法权益"]⟩
theorem rule_e431ec3760cc_12 (x : Record) :
    review check_e431ec3760cc_12 x = .missing ↔ gap check_e431ec3760cc_12 x :=
  missing_iff check_e431ec3760cc_12 x
example : tests check_e431ec3760cc_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第十五条（节选）　居民委员会应当指导和协助设立业主大会和选举业主委员会，协助指导和监督业主大会和业主委员会依法履行职责，协助调解物业纠纷；
并列三项任务
-/
def check_e431ec3760cc_15 : Rule := ⟨"居民委员会", "指导和协助设立业主大会和选举业主委员会", "协助指导和监督业主大会和业主委员会依法履行职责", ["协助调解物业纠纷"]⟩
theorem rule_e431ec3760cc_15 (x : Record) :
    review check_e431ec3760cc_15 x = .missing ↔ gap check_e431ec3760cc_15 x :=
  missing_iff check_e431ec3760cc_15 x
example : tests check_e431ec3760cc_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

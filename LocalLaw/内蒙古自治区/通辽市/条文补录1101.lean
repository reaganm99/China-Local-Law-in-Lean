import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第十三条（节选）　市、旗县级人民政府应当加强城市排水数字化建设，建立智慧排水信息系统并纳入智慧城市管理平台，提升排水监督管理水平。
并列三项任务
-/
def check_b81ffa0b4bf9_13 : Rule := ⟨"市、旗县级人民政府", "加强城市排水数字化建设", "建立智慧排水信息系统并纳入智慧城市管理平台", ["提升排水监督管理水平"]⟩
theorem rule_b81ffa0b4bf9_13 (x : Record) :
    review check_b81ffa0b4bf9_13 x = .missing ↔ gap check_b81ffa0b4bf9_13 x :=
  missing_iff check_b81ffa0b4bf9_13 x
example : tests check_b81ffa0b4bf9_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文节选
第四条（节选）　市、旗县级人民政府应当加强对行道树管理工作的领导，建立健全行道树管理协调及信息共享机制。
并列两项任务
-/
def check_d6cce980cd24_4 : Rule := ⟨"市、旗县级人民政府", "加强对行道树管理工作的领导", "建立健全行道树管理协调及信息共享机制", []⟩
theorem rule_d6cce980cd24_4 (x : Record) :
    review check_d6cce980cd24_4 x = .missing ↔ gap check_d6cce980cd24_4 x :=
  missing_iff check_d6cce980cd24_4 x
example : tests check_d6cce980cd24_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第五条（节选）　市人民政府有关部门、旗县级人民政府、通辽经济技术开发区管理委员会应当定期开展专题研判，协调解决疑难复杂诉求。
并列两项任务
-/
def check_fab52d7cb7af_5 : Rule := ⟨"市人民政府有关部门、旗县级人民政府、通辽经济技术开发区管理委员会", "定期开展专题研判", "协调解决疑难复杂诉求", []⟩
theorem rule_fab52d7cb7af_5 (x : Record) :
    review check_fab52d7cb7af_5 x = .missing ↔ gap check_fab52d7cb7af_5 x :=
  missing_iff check_fab52d7cb7af_5 x
example : tests check_fab52d7cb7af_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通辽市早夜市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
原文节选
第四条（节选）　市、旗县级人民政府、通辽经济技术开发区管理委员会应当加强对早夜市管理工作的组织领导，建立统一协调机制，研究解决早夜市管理的重大问题，督促指导有关部门和机构做好相关工作。
并列四项任务
-/
def check_ca1e47de9c90_4 : Rule := ⟨"市、旗县级人民政府、通辽经济技术开发区管理委员会", "加强对早夜市管理工作的组织领导", "建立统一协调机制", ["研究解决早夜市管理的重大问题", "督促指导有关部门和机构做好相关工作"]⟩
theorem rule_ca1e47de9c90_4 (x : Record) :
    review check_ca1e47de9c90_4 x = .missing ↔ gap check_ca1e47de9c90_4 x :=
  missing_iff check_ca1e47de9c90_4 x
example : tests check_ca1e47de9c90_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第七条（节选）　嘎查村民委员会、居民委员会应当明确极端天气应对人员，协助所在地人民政府和有关部门开展极端天气应对工作；
并列两项任务
-/
def check_aaaf00b61ab1_7 : Rule := ⟨"嘎查村民委员会、居民委员会", "明确极端天气应对人员", "协助所在地人民政府和有关部门开展极端天气应对工作", []⟩
theorem rule_aaaf00b61ab1_7 (x : Record) :
    review check_aaaf00b61ab1_7 x = .missing ↔ gap check_aaaf00b61ab1_7 x :=
  missing_iff check_aaaf00b61ab1_7 x
example : tests check_aaaf00b61ab1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第八条（节选）　市、旗县级人民政府应当推动极端天气应对知识宣传进机关、进乡村、进社区、进学校、进企业、进家庭、进网络，提高公众防范极端天气的意识和能力。
并列两项任务
-/
def check_aaaf00b61ab1_8 : Rule := ⟨"市、旗县级人民政府", "推动极端天气应对知识宣传进机关、进乡村、进社区、进学校、进企业、进家庭、进网络", "提高公众防范极端天气的意识和能力", []⟩
theorem rule_aaaf00b61ab1_8 (x : Record) :
    review check_aaaf00b61ab1_8 x = .missing ↔ gap check_aaaf00b61ab1_8 x :=
  missing_iff check_aaaf00b61ab1_8 x
example : tests check_aaaf00b61ab1_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第十二条（节选）　市、旗县级人民政府应当组织气象主管机构和应急管理、自然资源、水务、交通运输、住房和城乡建设、林业和草原、农牧等部门开展极端天气灾害风险调查，明确本级极端天气灾害风险存在的区域、时段、等级，划定重要防控区域、重点防控期、重大风险点，采取隐患治理措施和安全防范措施。
并列四项任务
-/
def check_aaaf00b61ab1_12 : Rule := ⟨"市、旗县级人民政府", "组织气象主管机构和应急管理、自然资源、水务、交通运输、住房和城乡建设、林业和草原、农牧等部门开展极端天气灾害风险调查", "明确本级极端天气灾害风险存在的区域、时段、等级", ["划定重要防控区域、重点防控期、重大风险点", "采取隐患治理措施和安全防范措施"]⟩
theorem rule_aaaf00b61ab1_12 (x : Record) :
    review check_aaaf00b61ab1_12 x = .missing ↔ gap check_aaaf00b61ab1_12 x :=
  missing_iff check_aaaf00b61ab1_12 x
example : tests check_aaaf00b61ab1_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第七条（节选）　工会、共青团、妇联等人民团体应当发挥自身优势，组织开展移风易俗主题实践、教育培训、志愿服务、评优选树等工作。
并列两项任务
-/
def check_bb92fda25d60_7 : Rule := ⟨"工会、共青团、妇联等人民团体", "发挥自身优势", "组织开展移风易俗主题实践、教育培训、志愿服务、评优选树等工作", []⟩
theorem rule_bb92fda25d60_7 (x : Record) :
    review check_bb92fda25d60_7 x = .missing ↔ gap check_bb92fda25d60_7 x :=
  missing_iff check_bb92fda25d60_7 x
example : tests check_bb92fda25d60_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第二十一条（节选）　市、旗县级人民政府应当建立健全联合执法机制，开展移风易俗领域违法违规行为专项治理。
并列两项任务
-/
def check_bb92fda25d60_21 : Rule := ⟨"市、旗县级人民政府", "建立健全联合执法机制", "开展移风易俗领域违法违规行为专项治理", []⟩
theorem rule_bb92fda25d60_21 (x : Record) :
    review check_bb92fda25d60_21 x = .missing ↔ gap check_bb92fda25d60_21 x :=
  missing_iff check_bb92fda25d60_21 x
example : tests check_bb92fda25d60_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

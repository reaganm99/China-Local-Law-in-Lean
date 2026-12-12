import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第七条（节选）　城市社区、居民委员会及相关社会组织应当倡导、督促养犬人依法养犬、文明养犬，协助政府有关部门做好养犬管理工作。
并列两项任务
-/
def check_3d12b3eb342e_7 : Rule := ⟨"城市社区、居民委员会及相关社会组织", "倡导、督促养犬人依法养犬、文明养犬", "协助政府有关部门做好养犬管理工作", []⟩
theorem rule_3d12b3eb342e_7 (x : Record) :
    review check_3d12b3eb342e_7 x = .missing ↔ gap check_3d12b3eb342e_7 x :=
  missing_iff check_3d12b3eb342e_7 x
example : tests check_3d12b3eb342e_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第七条（节选）　市、县（区）、乡（镇）人民政府和村民委员会应当加强农村人居环境治理的宣传教育，提高公众参与农村人居环境治理的意识。
并列两项任务
-/
def check_b3804afb5945_7 : Rule := ⟨"市、县（区）、乡（镇）人民政府和村民委员会", "加强农村人居环境治理的宣传教育", "提高公众参与农村人居环境治理的意识", []⟩
theorem rule_b3804afb5945_7 (x : Record) :
    review check_b3804afb5945_7 x = .missing ↔ gap check_b3804afb5945_7 x :=
  missing_iff check_b3804afb5945_7 x
example : tests check_b3804afb5945_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第十二条（节选）　市、县（区）人民政府及有关部门应当加强对滑雪（滑冰）场安全工作的领导，完善应急救援体系，提升应急救援能力。
并列三项任务
-/
def check_da4e42fac18c_12 : Rule := ⟨"市、县（区）人民政府及有关部门", "加强对滑雪（滑冰）场安全工作的领导", "完善应急救援体系", ["提升应急救援能力"]⟩
theorem rule_da4e42fac18c_12 (x : Record) :
    review check_da4e42fac18c_12 x = .missing ↔ gap check_da4e42fac18c_12 x :=
  missing_iff check_da4e42fac18c_12 x
example : tests check_da4e42fac18c_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第十三条（节选）　市、县（区）人民政府应当制定冰雪旅游产业发展政策，扶持冰雪旅游项目及相关产业的融合发展。
并列两项任务
-/
def check_da4e42fac18c_13 : Rule := ⟨"市、县（区）人民政府", "制定冰雪旅游产业发展政策", "扶持冰雪旅游项目及相关产业的融合发展", []⟩
theorem rule_da4e42fac18c_13 (x : Record) :
    review check_da4e42fac18c_13 x = .missing ↔ gap check_da4e42fac18c_13 x :=
  missing_iff check_da4e42fac18c_13 x
example : tests check_da4e42fac18c_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第三十条（节选）　市、县（区）人民政府应当统筹规划冰雪旅游休闲商业街区建设，支持创建非遗展示和传统工艺制作景区化经营模式。
并列两项任务
-/
def check_da4e42fac18c_30 : Rule := ⟨"市、县（区）人民政府", "统筹规划冰雪旅游休闲商业街区建设", "支持创建非遗展示和传统工艺制作景区化经营模式", []⟩
theorem rule_da4e42fac18c_30 (x : Record) :
    review check_da4e42fac18c_30 x = .missing ↔ gap check_da4e42fac18c_30 x :=
  missing_iff check_da4e42fac18c_30 x
example : tests check_da4e42fac18c_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第三十六条（节选）　市、县（区）人民政府应当建立冰雪产业人才引进机制，引进冰雪运动专业教练员和运营管理、科研开发等专业人才，建立冰雪志愿者服务团队。
并列三项任务
-/
def check_da4e42fac18c_36 : Rule := ⟨"市、县（区）人民政府", "建立冰雪产业人才引进机制", "引进冰雪运动专业教练员和运营管理、科研开发等专业人才", ["建立冰雪志愿者服务团队"]⟩
theorem rule_da4e42fac18c_36 (x : Record) :
    review check_da4e42fac18c_36 x = .missing ↔ gap check_da4e42fac18c_36 x :=
  missing_iff check_da4e42fac18c_36 x
example : tests check_da4e42fac18c_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第三十七条（节选）　市、县（区）人民政府应当健全冰雪运动教育培训体系，引导社会力量创办冰雪运动培训机构，支持开展冰雪运动师资力量培训工作。
并列三项任务
-/
def check_da4e42fac18c_37 : Rule := ⟨"市、县（区）人民政府", "健全冰雪运动教育培训体系", "引导社会力量创办冰雪运动培训机构", ["支持开展冰雪运动师资力量培训工作"]⟩
theorem rule_da4e42fac18c_37 (x : Record) :
    review check_da4e42fac18c_37 x = .missing ↔ gap check_da4e42fac18c_37 x :=
  missing_iff check_da4e42fac18c_37 x
example : tests check_da4e42fac18c_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第三十八条（节选）　市、县（区）人民政府应当构建冰雪产业科研创新公共平台，采取对外合作、产学研用结合等方式，培育冰雪产业科研力量。
并列三项任务
-/
def check_da4e42fac18c_38 : Rule := ⟨"市、县（区）人民政府", "构建冰雪产业科研创新公共平台", "采取对外合作、产学研用结合等方式", ["培育冰雪产业科研力量"]⟩
theorem rule_da4e42fac18c_38 (x : Record) :
    review check_da4e42fac18c_38 x = .missing ↔ gap check_da4e42fac18c_38 x :=
  missing_iff check_da4e42fac18c_38 x
example : tests check_da4e42fac18c_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第四十一条（节选）　市、县（区）人民政府应当发挥冰雪产业发展资金引领和政策导向作用，创新投融资机制，统筹运用相关专项资金和专项债券，引导社会资本投入冰雪产业基建、运营和装备制造。
并列四项任务
-/
def check_da4e42fac18c_41 : Rule := ⟨"市、县（区）人民政府", "发挥冰雪产业发展资金引领和政策导向作用", "创新投融资机制", ["统筹运用相关专项资金和专项债券", "引导社会资本投入冰雪产业基建、运营和装备制造"]⟩
theorem rule_da4e42fac18c_41 (x : Record) :
    review check_da4e42fac18c_41 x = .missing ↔ gap check_da4e42fac18c_41 x :=
  missing_iff check_da4e42fac18c_41 x
example : tests check_da4e42fac18c_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第四十二条（节选）　市、县（区）人民政府应当优化冰雪产业营商环境，鼓励企业以资本、技术以及管理等要素参与冰雪旅游经营管理。
并列两项任务
-/
def check_da4e42fac18c_42 : Rule := ⟨"市、县（区）人民政府", "优化冰雪产业营商环境", "鼓励企业以资本、技术以及管理等要素参与冰雪旅游经营管理", []⟩
theorem rule_da4e42fac18c_42 (x : Record) :
    review check_da4e42fac18c_42 x = .missing ↔ gap check_da4e42fac18c_42 x :=
  missing_iff check_da4e42fac18c_42 x
example : tests check_da4e42fac18c_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第四十五条（节选）　应急、消防等有关部门应当建立健全预警和应急机制，完善医疗保障和安全救助体系，加强场地设施和道路交通监管。
并列三项任务
-/
def check_da4e42fac18c_45 : Rule := ⟨"应急、消防等有关部门", "建立健全预警和应急机制", "完善医疗保障和安全救助体系", ["加强场地设施和道路交通监管"]⟩
theorem rule_da4e42fac18c_45 (x : Record) :
    review check_da4e42fac18c_45 x = .missing ↔ gap check_da4e42fac18c_45 x :=
  missing_iff check_da4e42fac18c_45 x
example : tests check_da4e42fac18c_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第三十条（节选）　市、县（区）人民政府应当建立政府有关部门、街道办事处、乡（镇）人民政府工作与社区工作的有效衔接机制，推进社区就业、社会保障、公共卫生、养老服务、文体教育、公益法律、社会治安以及生态文明等基本公共服务体系建设。
并列两项任务
-/
def check_81363e7a7b78_30 : Rule := ⟨"市、县（区）人民政府", "建立政府有关部门、街道办事处、乡（镇）人民政府工作与社区工作的有效衔接机制", "推进社区就业、社会保障、公共卫生、养老服务、文体教育、公益法律、社会治安以及生态文明等基本公共服务体系建设", []⟩
theorem rule_81363e7a7b78_30 (x : Record) :
    review check_81363e7a7b78_30 x = .missing ↔ gap check_81363e7a7b78_30 x :=
  missing_iff check_81363e7a7b78_30 x
example : tests check_81363e7a7b78_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当采取措施，加强生活垃圾源头减量、分类管理、资源化利用的知识宣传教育，提高公众生活垃圾分类投放意识。
并列三项任务
-/
def check_1b2583f55ed4_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", "采取措施", "加强生活垃圾源头减量、分类管理、资源化利用的知识宣传教育", ["提高公众生活垃圾分类投放意识"]⟩
theorem rule_1b2583f55ed4_6 (x : Record) :
    review check_1b2583f55ed4_6 x = .missing ↔ gap check_1b2583f55ed4_6 x :=
  missing_iff check_1b2583f55ed4_6 x
example : tests check_1b2583f55ed4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第七条（节选）　市、县（区）人民政府环境卫生主管部门应当建立生活垃圾分类投放激励机制，引导单位和个人形成生活垃圾分类投放的良好行为规范。
并列两项任务
-/
def check_1b2583f55ed4_7 : Rule := ⟨"市、县（区）人民政府环境卫生主管部门", "建立生活垃圾分类投放激励机制", "引导单位和个人形成生活垃圾分类投放的良好行为规范", []⟩
theorem rule_1b2583f55ed4_7 (x : Record) :
    review check_1b2583f55ed4_7 x = .missing ↔ gap check_1b2583f55ed4_7 x :=
  missing_iff check_1b2583f55ed4_7 x
example : tests check_1b2583f55ed4_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第二十七条（节选）　市、县（区）人民政府环境卫生主管部门应当制定生活垃圾分类收集、分类运输、分类处理应急预案，建立应急机制。
并列两项任务
-/
def check_1b2583f55ed4_27 : Rule := ⟨"市、县（区）人民政府环境卫生主管部门", "制定生活垃圾分类收集、分类运输、分类处理应急预案", "建立应急机制", []⟩
theorem rule_1b2583f55ed4_27 (x : Record) :
    review check_1b2583f55ed4_27 x = .missing ↔ gap check_1b2583f55ed4_27 x :=
  missing_iff check_1b2583f55ed4_27 x
example : tests check_1b2583f55ed4_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第二十二条（节选）　城市绿化行政主管部门应当建立古树名木和古树后备资源的档案和标志，划定保护范围，加强养护管理。
并列三项任务
-/
def check_d5bbabc1c327_22 : Rule := ⟨"城市绿化行政主管部门", "建立古树名木和古树后备资源的档案和标志", "划定保护范围", ["加强养护管理"]⟩
theorem rule_d5bbabc1c327_22 (x : Record) :
    review check_d5bbabc1c327_22 x = .missing ↔ gap check_d5bbabc1c327_22 x :=
  missing_iff check_d5bbabc1c327_22 x
example : tests check_d5bbabc1c327_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第十九条（节选）　红十字会组织应当积极开展社会化救护培训，提升公民救护能力。
并列两项任务
-/
def check_4bd7faafca9d_19 : Rule := ⟨"红十字会组织", "积极开展社会化救护培训", "提升公民救护能力", []⟩
theorem rule_4bd7faafca9d_19 (x : Record) :
    review check_4bd7faafca9d_19 x = .missing ↔ gap check_4bd7faafca9d_19 x :=
  missing_iff check_4bd7faafca9d_19 x
example : tests check_4bd7faafca9d_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第三十四条（节选）　市、县（区）精神文明建设工作机构应当建立文明程度指数测评体系，定期开展测评，公布测评结果。
并列三项任务
-/
def check_4bd7faafca9d_34 : Rule := ⟨"市、县（区）精神文明建设工作机构", "建立文明程度指数测评体系", "定期开展测评", ["公布测评结果"]⟩
theorem rule_4bd7faafca9d_34 (x : Record) :
    review check_4bd7faafca9d_34 x = .missing ↔ gap check_4bd7faafca9d_34 x :=
  missing_iff check_4bd7faafca9d_34 x
example : tests check_4bd7faafca9d_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第八条（节选）　市、县、区人民政府应当组织开展水源保护宣传，普及水源保护的法律法规和科学知识。
并列两项任务
-/
def check_84ac870ae1df_8 : Rule := ⟨"市、县、区人民政府", "组织开展水源保护宣传", "普及水源保护的法律法规和科学知识", []⟩
theorem rule_84ac870ae1df_8 (x : Record) :
    review check_84ac870ae1df_8 x = .missing ↔ gap check_84ac870ae1df_8 x :=
  missing_iff check_84ac870ae1df_8 x
example : tests check_84ac870ae1df_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

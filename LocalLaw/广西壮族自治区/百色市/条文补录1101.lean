import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第五条（节选）　隆林各族自治县、西林县人民政府应当加强本行政区域万峰湖保护范围内基础设施、公共服务设施和其他配套设施的建设与管理，组织落实万峰湖生态环境保护实施方案各项具体工作。
并列两项任务
-/
def check_ab2bef1e2114_5 : Rule := ⟨"隆林各族自治县、西林县人民政府", "加强本行政区域万峰湖保护范围内基础设施、公共服务设施和其他配套设施的建设与管理", "组织落实万峰湖生态环境保护实施方案各项具体工作", []⟩
theorem rule_ab2bef1e2114_5 (x : Record) :
    review check_ab2bef1e2114_5 x = .missing ↔ gap check_ab2bef1e2114_5 x :=
  missing_iff check_ab2bef1e2114_5 x
example : tests check_ab2bef1e2114_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第二十五条（节选）　隆林各族自治县、西林县人民政府应当建立万峰湖保护范围漂浮物清理机制，组织有关部门清理处置漂浮物、垃圾等废弃物。
并列两项任务
-/
def check_ab2bef1e2114_25 : Rule := ⟨"隆林各族自治县、西林县人民政府", "建立万峰湖保护范围漂浮物清理机制", "组织有关部门清理处置漂浮物、垃圾等废弃物", []⟩
theorem rule_ab2bef1e2114_25 (x : Record) :
    review check_ab2bef1e2114_25 x = .missing ↔ gap check_ab2bef1e2114_25 x :=
  missing_iff check_ab2bef1e2114_25 x
example : tests check_ab2bef1e2114_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第二十七条（节选）　市和隆林各族自治县、西林县人民政府及其有关部门应当制定、落实优惠政策和措施，鼓励万峰湖保护范围内的群众种植水源涵养林、水土保持林。
并列两项任务
-/
def check_ab2bef1e2114_27 : Rule := ⟨"市和隆林各族自治县、西林县人民政府及其有关部门", "制定、落实优惠政策和措施", "鼓励万峰湖保护范围内的群众种植水源涵养林、水土保持林", []⟩
theorem rule_ab2bef1e2114_27 (x : Record) :
    review check_ab2bef1e2114_27 x = .missing ↔ gap check_ab2bef1e2114_27 x :=
  missing_iff check_ab2bef1e2114_27 x
example : tests check_ab2bef1e2114_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第七条（节选）　市、县（市、区）人民政府应当制定相关政策措施，扶持、促进农贸市场建设和升级改造。
并列两项任务
-/
def check_a218b639cc4c_7 : Rule := ⟨"市、县（市、区）人民政府", "制定相关政策措施", "扶持、促进农贸市场建设和升级改造", []⟩
theorem rule_a218b639cc4c_7 (x : Record) :
    review check_a218b639cc4c_7 x = .missing ↔ gap check_a218b639cc4c_7 x :=
  missing_iff check_a218b639cc4c_7 x
example : tests check_a218b639cc4c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第三十五条（节选）　市、流域内县（市、区）人民政府应当建立黑臭水体长效管理机制，明确水体养护的职责分工和责任单位，定期开展水体日常维护与监督管理。
并列三项任务
-/
def check_61ffad8d2e7d_35 : Rule := ⟨"市、流域内县（市、区）人民政府", "建立黑臭水体长效管理机制", "明确水体养护的职责分工和责任单位", ["定期开展水体日常维护与监督管理"]⟩
theorem rule_61ffad8d2e7d_35 (x : Record) :
    review check_61ffad8d2e7d_35 x = .missing ↔ gap check_61ffad8d2e7d_35 x :=
  missing_iff check_61ffad8d2e7d_35 x
example : tests check_61ffad8d2e7d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第十六条（节选）　市、县（市、区）人民政府应当推广地下综合管廊建设，建立地下管线综合信息系统。
并列两项任务
-/
def check_5e148edcf900_16 : Rule := ⟨"市、县（市、区）人民政府", "推广地下综合管廊建设", "建立地下管线综合信息系统", []⟩
theorem rule_5e148edcf900_16 (x : Record) :
    review check_5e148edcf900_16 x = .missing ↔ gap check_5e148edcf900_16 x :=
  missing_iff check_5e148edcf900_16 x
example : tests check_5e148edcf900_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文节选
第八条（节选）　百色市、德保县人民政府农业农村主管部门应当组织开展德保矮马种马遗传性能评估、生产性能测定、选种选配、科学饲养、疫病防控等工作，建立德保矮马良种繁育体系。
并列两项任务
-/
def check_08596994b7e2_8 : Rule := ⟨"百色市、德保县人民政府农业农村主管部门", "组织开展德保矮马种马遗传性能评估、生产性能测定、选种选配、科学饲养、疫病防控等工作", "建立德保矮马良种繁育体系", []⟩
theorem rule_08596994b7e2_8 (x : Record) :
    review check_08596994b7e2_8 x = .missing ↔ gap check_08596994b7e2_8 x :=
  missing_iff check_08596994b7e2_8 x
example : tests check_08596994b7e2_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文节选
第十一条（节选）　百色市、德保县人民政府及其有关部门应当采取政策扶持、技术服务等措施，培育德保矮马养殖企业、养殖合作社、养殖户等养殖主体。
并列两项任务
-/
def check_08596994b7e2_11 : Rule := ⟨"百色市、德保县人民政府及其有关部门", "采取政策扶持、技术服务等措施", "培育德保矮马养殖企业、养殖合作社、养殖户等养殖主体", []⟩
theorem rule_08596994b7e2_11 (x : Record) :
    review check_08596994b7e2_11 x = .missing ↔ gap check_08596994b7e2_11 x :=
  missing_iff check_08596994b7e2_11 x
example : tests check_08596994b7e2_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文节选
第十四条（节选）　百色市、德保县人民政府应当建立健全德保矮马遗传资源保护与利用相关人才引进、培育机制，建设专业化人才队伍。
并列两项任务
-/
def check_08596994b7e2_14 : Rule := ⟨"百色市、德保县人民政府", "建立健全德保矮马遗传资源保护与利用相关人才引进、培育机制", "建设专业化人才队伍", []⟩
theorem rule_08596994b7e2_14 (x : Record) :
    review check_08596994b7e2_14 x = .missing ↔ gap check_08596994b7e2_14 x :=
  missing_iff check_08596994b7e2_14 x
example : tests check_08596994b7e2_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当加强扬尘污染防治宣传，普及扬尘污染防治法律法规和科学知识，提高公众的扬尘污染防治意识，鼓励和引导公众参与扬尘污染防治。
并列四项任务
-/
def check_dda2eaa1bdba_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强扬尘污染防治宣传", "普及扬尘污染防治法律法规和科学知识", ["提高公众的扬尘污染防治意识", "鼓励和引导公众参与扬尘污染防治"]⟩
theorem rule_dda2eaa1bdba_6 (x : Record) :
    review check_dda2eaa1bdba_6 x = .missing ↔ gap check_dda2eaa1bdba_6 x :=
  missing_iff check_dda2eaa1bdba_6 x
example : tests check_dda2eaa1bdba_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第十条（节选）　市、县（市、区）文物行政主管部门应当定期开展本行政区域内旧石器时代遗址的资源普查和专项调查，建立档案和信息管理数据库。
并列两项任务
-/
def check_751e73347d25_10 : Rule := ⟨"市、县（市、区）文物行政主管部门", "定期开展本行政区域内旧石器时代遗址的资源普查和专项调查", "建立档案和信息管理数据库", []⟩
theorem rule_751e73347d25_10 (x : Record) :
    review check_751e73347d25_10 x = .missing ↔ gap check_751e73347d25_10 x :=
  missing_iff check_751e73347d25_10 x
example : tests check_751e73347d25_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第七条（节选）　市、县（市、区）人民政府农业农村主管部门应当采取资金扶持、示范带动、技术服务等措施，支持开展芒果良种繁育、示范、推广。
并列两项任务
-/
def check_ce0ed6dd129c_7 : Rule := ⟨"市、县（市、区）人民政府农业农村主管部门", "采取资金扶持、示范带动、技术服务等措施", "支持开展芒果良种繁育、示范、推广", []⟩
theorem rule_ce0ed6dd129c_7 (x : Record) :
    review check_ce0ed6dd129c_7 x = .missing ↔ gap check_ce0ed6dd129c_7 x :=
  missing_iff check_ce0ed6dd129c_7 x
example : tests check_ce0ed6dd129c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第十条（节选）　市、县（市、区）人民政府应当组织规划建设芒果种植示范基地，开展示范基地认定。
并列两项任务
-/
def check_ce0ed6dd129c_10 : Rule := ⟨"市、县（市、区）人民政府", "组织规划建设芒果种植示范基地", "开展示范基地认定", []⟩
theorem rule_ce0ed6dd129c_10 (x : Record) :
    review check_ce0ed6dd129c_10 x = .missing ↔ gap check_ce0ed6dd129c_10 x :=
  missing_iff check_ce0ed6dd129c_10 x
example : tests check_ce0ed6dd129c_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第十六条（节选）　市、县（市、区）人民政府商务主管部门应当指导发展对外贸易，采取加强国际市场研究、提供信息和营销服务等措施，支持芒果生产经营者拓展国际市场。
并列三项任务
-/
def check_ce0ed6dd129c_16 : Rule := ⟨"市、县（市、区）人民政府商务主管部门", "指导发展对外贸易", "采取加强国际市场研究、提供信息和营销服务等措施", ["支持芒果生产经营者拓展国际市场"]⟩
theorem rule_ce0ed6dd129c_16 (x : Record) :
    review check_ce0ed6dd129c_16 x = .missing ↔ gap check_ce0ed6dd129c_16 x :=
  missing_iff check_ce0ed6dd129c_16 x
example : tests check_ce0ed6dd129c_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第二十二条（节选）　市、县（市、区）人民政府市场监督管理、农业农村等有关部门应当指导芒果生产经营者执行国家强制性标准和采用有关推荐性标准，推进实施全产业链标准。
并列两项任务
-/
def check_ce0ed6dd129c_22 : Rule := ⟨"市、县（市、区）人民政府市场监督管理、农业农村等有关部门", "指导芒果生产经营者执行国家强制性标准和采用有关推荐性标准", "推进实施全产业链标准", []⟩
theorem rule_ce0ed6dd129c_22 (x : Record) :
    review check_ce0ed6dd129c_22 x = .missing ↔ gap check_ce0ed6dd129c_22 x :=
  missing_iff check_ce0ed6dd129c_22 x
example : tests check_ce0ed6dd129c_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第二十七条（节选）　市、县（市、区）人民政府及其有关部门应当开展公益宣传和组织参与品牌价值评估、品牌评比等活动，加强芒果品牌宣传。
并列两项任务
-/
def check_ce0ed6dd129c_27 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "开展公益宣传和组织参与品牌价值评估、品牌评比等活动", "加强芒果品牌宣传", []⟩
theorem rule_ce0ed6dd129c_27 (x : Record) :
    review check_ce0ed6dd129c_27 x = .missing ↔ gap check_ce0ed6dd129c_27 x :=
  missing_iff check_ce0ed6dd129c_27 x
example : tests check_ce0ed6dd129c_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第三十条（节选）　市、县（市、区）人民政府及其有关部门应当加强芒果文化保护和传承，组织开展芒果文化节、采摘节等活动，支持创作芒果文艺作品和文创产品。
并列三项任务
-/
def check_ce0ed6dd129c_30 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强芒果文化保护和传承", "组织开展芒果文化节、采摘节等活动", ["支持创作芒果文艺作品和文创产品"]⟩
theorem rule_ce0ed6dd129c_30 (x : Record) :
    review check_ce0ed6dd129c_30 x = .missing ↔ gap check_ce0ed6dd129c_30 x :=
  missing_iff check_ce0ed6dd129c_30 x
example : tests check_ce0ed6dd129c_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第三十一条（节选）　市、县（市、区）人民政府市场监督管理部门应当开展芒果品牌保护工作，加强与农业农村、公安、交通运输等部门和海关、邮政等有关单位执法协作，依法查处侵犯注册商标专用权、冒用地理标志专用标志、以假充真、以次充好等违法行为。
并列三项任务
-/
def check_ce0ed6dd129c_31 : Rule := ⟨"市、县（市、区）人民政府市场监督管理部门", "开展芒果品牌保护工作", "加强与农业农村、公安、交通运输等部门和海关、邮政等有关单位执法协作", ["依法查处侵犯注册商标专用权、冒用地理标志专用标志、以假充真、以次充好等违法行为"]⟩
theorem rule_ce0ed6dd129c_31 (x : Record) :
    review check_ce0ed6dd129c_31 x = .missing ↔ gap check_ce0ed6dd129c_31 x :=
  missing_iff check_ce0ed6dd129c_31 x
example : tests check_ce0ed6dd129c_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当引进和培养芒果产业高层次人才、技术技能人才，加强本土人才和新型职业农民的培育。
并列两项任务
-/
def check_ce0ed6dd129c_34 : Rule := ⟨"市、县（市、区）人民政府", "引进和培养芒果产业高层次人才、技术技能人才", "加强本土人才和新型职业农民的培育", []⟩
theorem rule_ce0ed6dd129c_34 (x : Record) :
    review check_ce0ed6dd129c_34 x = .missing ↔ gap check_ce0ed6dd129c_34 x :=
  missing_iff check_ce0ed6dd129c_34 x
example : tests check_ce0ed6dd129c_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

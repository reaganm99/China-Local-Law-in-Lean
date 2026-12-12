import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第十九条（节选）　市、县（市、区）人民政府应当采取有效措施推进秸秆综合利用科技创新，建立秸秆综合利用科技示范基地，开展秸秆综合利用技术培训，提升秸秆综合利用的技术能力。
并列四项任务
-/
def check_d9b303518fd9_19 : Rule := ⟨"市、县（市、区）人民政府", "采取有效措施推进秸秆综合利用科技创新", "建立秸秆综合利用科技示范基地", ["开展秸秆综合利用技术培训", "提升秸秆综合利用的技术能力"]⟩
theorem rule_d9b303518fd9_19 (x : Record) :
    review check_d9b303518fd9_19 x = .missing ↔ gap check_d9b303518fd9_19 x :=
  missing_iff check_d9b303518fd9_19 x
example : tests check_d9b303518fd9_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立健全激励机制，加大财税、信贷、用地、用电、交通、保险、政府采购等政策扶持力度，统筹推进秸秆露天禁烧和综合利用工作。
并列三项任务
-/
def check_d9b303518fd9_21 : Rule := ⟨"市、县（市、区）人民政府", "建立健全激励机制", "加大财税、信贷、用地、用电、交通、保险、政府采购等政策扶持力度", ["统筹推进秸秆露天禁烧和综合利用工作"]⟩
theorem rule_d9b303518fd9_21 (x : Record) :
    review check_d9b303518fd9_21 x = .missing ↔ gap check_d9b303518fd9_21 x :=
  missing_iff check_d9b303518fd9_21 x
example : tests check_d9b303518fd9_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第十条（节选）　市、县（市、区）人民政府和乡（镇）人民政府应当鼓励、引导农村村民适度有序集中建房，统筹安排集中居住区供电、供水、供气、道路、通信、垃圾和污水处理等配套设施及公共服务设施的建设。
并列两项任务
-/
def check_200235256754_10 : Rule := ⟨"市、县（市、区）人民政府和乡（镇）人民政府", "鼓励、引导农村村民适度有序集中建房", "统筹安排集中居住区供电、供水、供气、道路、通信、垃圾和污水处理等配套设施及公共服务设施的建设", []⟩
theorem rule_200235256754_10 (x : Record) :
    review check_200235256754_10 x = .missing ↔ gap check_200235256754_10 x :=
  missing_iff check_200235256754_10 x
example : tests check_200235256754_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当制定非物质文化遗产保护传承扶持政策，鼓励非物质文化遗产传承。
并列两项任务
-/
def check_691de0cbc7a1_22 : Rule := ⟨"市、县（市、区）人民政府", "制定非物质文化遗产保护传承扶持政策", "鼓励非物质文化遗产传承", []⟩
theorem rule_691de0cbc7a1_22 (x : Record) :
    review check_691de0cbc7a1_22 x = .missing ↔ gap check_691de0cbc7a1_22 x :=
  missing_iff check_691de0cbc7a1_22 x
example : tests check_691de0cbc7a1_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第十七条（节选）　政务、供水、供电、供气、公交等服务单位应当发挥窗口文明示范作用，优化办事流程和手续，推广网上预约和办理，提供便捷高效、文明礼貌的服务。
并列四项任务
-/
def check_5c08062ae83b_17 : Rule := ⟨"政务、供水、供电、供气、公交等服务单位", "发挥窗口文明示范作用", "优化办事流程和手续", ["推广网上预约和办理", "提供便捷高效、文明礼貌的服务"]⟩
theorem rule_5c08062ae83b_17 (x : Record) :
    review check_5c08062ae83b_17 x = .missing ↔ gap check_5c08062ae83b_17 x :=
  missing_iff check_5c08062ae83b_17 x
example : tests check_5c08062ae83b_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立诚信宣传教育制度，定期开展信用承诺、诚信经营、放心消费等主题实践活动。
并列两项任务
-/
def check_5c08062ae83b_20 : Rule := ⟨"市、县（市、区）人民政府", "建立诚信宣传教育制度", "定期开展信用承诺、诚信经营、放心消费等主题实践活动", []⟩
theorem rule_5c08062ae83b_20 (x : Record) :
    review check_5c08062ae83b_20 x = .missing ↔ gap check_5c08062ae83b_20 x :=
  missing_iff check_5c08062ae83b_20 x
example : tests check_5c08062ae83b_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加大政府投资和扶持力度，保障公共停车设施建设所需资金。
并列两项任务
-/
def check_6354d1eb0403_12 : Rule := ⟨"市、县（市、区）人民政府", "加大政府投资和扶持力度", "保障公共停车设施建设所需资金", []⟩
theorem rule_6354d1eb0403_12 (x : Record) :
    review check_6354d1eb0403_12 x = .missing ↔ gap check_6354d1eb0403_12 x :=
  missing_iff check_6354d1eb0403_12 x
example : tests check_6354d1eb0403_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强健康教育与健康促进机构建设，健全工作网络，组织全社会开展健康教育与健康促进活动。
并列三项任务
-/
def check_5f325bef89f7_5 : Rule := ⟨"市、县（市、区）人民政府", "加强健康教育与健康促进机构建设", "健全工作网络", ["组织全社会开展健康教育与健康促进活动"]⟩
theorem rule_5f325bef89f7_5 (x : Record) :
    review check_5f325bef89f7_5 x = .missing ↔ gap check_5f325bef89f7_5 x :=
  missing_iff check_5f325bef89f7_5 x
example : tests check_5f325bef89f7_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第十一条（节选）　各级人民政府及其相关部门、街道办事处、村（居）民委员会应当加强城乡规划法律法规宣传，提高公民、法人和其他组织守法意识和监督意识。
并列两项任务
-/
def check_bb257f50462f_11 : Rule := ⟨"各级人民政府及其相关部门、街道办事处、村（居）民委员会", "加强城乡规划法律法规宣传", "提高公民、法人和其他组织守法意识和监督意识", []⟩
theorem rule_bb257f50462f_11 (x : Record) :
    review check_bb257f50462f_11 x = .missing ↔ gap check_bb257f50462f_11 x :=
  missing_iff check_bb257f50462f_11 x
example : tests check_bb257f50462f_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

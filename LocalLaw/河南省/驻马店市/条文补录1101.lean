import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第十一条（节选）　市人民政府金融工作部门应当完善金融服务平台功能，整合融资需求、金融供给、政务数据等信息，提升企业获得信贷的便利度。
并列三项任务
-/
def check_d031c4f9c2b2_11 : Rule := ⟨"市人民政府金融工作部门", "完善金融服务平台功能", "整合融资需求、金融供给、政务数据等信息", ["提升企业获得信贷的便利度"]⟩
theorem rule_d031c4f9c2b2_11 (x : Record) :
    review check_d031c4f9c2b2_11 x = .missing ↔ gap check_d031c4f9c2b2_11 x :=
  missing_iff check_d031c4f9c2b2_11 x
example : tests check_d031c4f9c2b2_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第十二条（节选）　市、县（区）人民政府及有关部门应当加大对企业创新扶持力度，推进科技创新平台建设，促进企业与高校及科研院所的合作，提高科技成果转化率。
并列四项任务
-/
def check_d031c4f9c2b2_12 : Rule := ⟨"市、县（区）人民政府及有关部门", "加大对企业创新扶持力度", "推进科技创新平台建设", ["促进企业与高校及科研院所的合作", "提高科技成果转化率"]⟩
theorem rule_d031c4f9c2b2_12 (x : Record) :
    review check_d031c4f9c2b2_12 x = .missing ↔ gap check_d031c4f9c2b2_12 x :=
  missing_iff check_d031c4f9c2b2_12 x
example : tests check_d031c4f9c2b2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第二十五条（节选）　市、县（区）人民政府及其有关部门应当建立政企沟通机制，帮助企业解决发展中的重大问题。
并列两项任务
-/
def check_d031c4f9c2b2_25 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立政企沟通机制", "帮助企业解决发展中的重大问题", []⟩
theorem rule_d031c4f9c2b2_25 (x : Record) :
    review check_d031c4f9c2b2_25 x = .missing ↔ gap check_d031c4f9c2b2_25 x :=
  missing_iff check_d031c4f9c2b2_25 x
example : tests check_d031c4f9c2b2_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第三十条（节选）　司法行政部门应当充分发挥律师服务经济社会发展的职能作用，开展民营企业法治体检活动，帮助企业防范法律风险；
并列三项任务
-/
def check_d031c4f9c2b2_30 : Rule := ⟨"司法行政部门", "充分发挥律师服务经济社会发展的职能作用", "开展民营企业法治体检活动", ["帮助企业防范法律风险"]⟩
theorem rule_d031c4f9c2b2_30 (x : Record) :
    review check_d031c4f9c2b2_30 x = .missing ↔ gap check_d031c4f9c2b2_30 x :=
  missing_iff check_d031c4f9c2b2_30 x
example : tests check_d031c4f9c2b2_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第七条（节选）　市、县、区人民政府和有关单位应当定期开展节约用水宣传教育，提高全民节约用水意识。
并列两项任务
-/
def check_065526bfbc6a_7 : Rule := ⟨"市、县、区人民政府和有关单位", "定期开展节约用水宣传教育", "提高全民节约用水意识", []⟩
theorem rule_065526bfbc6a_7 (x : Record) :
    review check_065526bfbc6a_7 x = .missing ↔ gap check_065526bfbc6a_7 x :=
  missing_iff check_065526bfbc6a_7 x
example : tests check_065526bfbc6a_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第三十二条（节选）　市、县、区人民政府应当建立应急处置联动机制，协调、解决城市公共汽车客运安全方面的重大问题。
并列两项任务
-/
def check_a33f5a33cc2b_32 : Rule := ⟨"市、县、区人民政府", "建立应急处置联动机制", "协调、解决城市公共汽车客运安全方面的重大问题", []⟩
theorem rule_a33f5a33cc2b_32 (x : Record) :
    review check_a33f5a33cc2b_32 x = .missing ↔ gap check_a33f5a33cc2b_32 x :=
  missing_iff check_a33f5a33cc2b_32 x
example : tests check_a33f5a33cc2b_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第三十九条（节选）　市、县（区）人民政府应当建立协调机制，协调、解决市容环境卫生管理工作中的重大问题。
并列两项任务
-/
def check_6e0584873b33_39 : Rule := ⟨"市、县（区）人民政府", "建立协调机制", "协调、解决市容环境卫生管理工作中的重大问题", []⟩
theorem rule_6e0584873b33_39 (x : Record) :
    review check_6e0584873b33_39 x = .missing ↔ gap check_6e0584873b33_39 x :=
  missing_iff check_6e0584873b33_39 x
example : tests check_6e0584873b33_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第二十四条（节选）　市、县（区）人民政府应当扩大公共交通网点，完善公共交通基础设施，提高公共交通出行比例；
并列三项任务
-/
def check_814908832c88_24 : Rule := ⟨"市、县（区）人民政府", "扩大公共交通网点", "完善公共交通基础设施", ["提高公共交通出行比例"]⟩
theorem rule_814908832c88_24 (x : Record) :
    review check_814908832c88_24 x = .missing ↔ gap check_814908832c88_24 x :=
  missing_iff check_814908832c88_24 x
example : tests check_814908832c88_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第六条（节选）　市、相关县（区）人民政府应当建立山体保护联席会议工作机制，研究山体保护方面的重大问题，协调解决各部门执法争议，定期组织开展联合执法活动。
并列四项任务
-/
def check_5feb71f4ca71_6 : Rule := ⟨"市、相关县（区）人民政府", "建立山体保护联席会议工作机制", "研究山体保护方面的重大问题", ["协调解决各部门执法争议", "定期组织开展联合执法活动"]⟩
theorem rule_5feb71f4ca71_6 (x : Record) :
    review check_5feb71f4ca71_6 x = .missing ↔ gap check_5feb71f4ca71_6 x :=
  missing_iff check_5feb71f4ca71_6 x
example : tests check_5feb71f4ca71_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第十五条（节选）　燃气经营者应当建立健全本单位燃气供应应急方案，提高燃气应急保障能力。
并列两项任务
-/
def check_7a125f218c58_15 : Rule := ⟨"燃气经营者", "建立健全本单位燃气供应应急方案", "提高燃气应急保障能力", []⟩
theorem rule_7a125f218c58_15 (x : Record) :
    review check_7a125f218c58_15 x = .missing ↔ gap check_7a125f218c58_15 x :=
  missing_iff check_7a125f218c58_15 x
example : tests check_7a125f218c58_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第二十五条（节选）　任何单位或者个人未经许可不得实施他人专利，
未办手续禁止分支
-/
def check_8ba98cc32898_25 : Rule := ⟨"任何单位或者个人", .prohibition, "许可", .license, "实施他人专利"⟩
theorem rule_8ba98cc32898_25 (e : Evidence) :
    review check_8ba98cc32898_25 e = .satisfied ↔ completed check_8ba98cc32898_25 e :=
  completed_iff check_8ba98cc32898_25 e
example : tests check_8ba98cc32898_25 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第二十条（节选）　兴建跨流域、跨行政区域的农村水利工程，或在行政区域边界地区兴建可能对相邻行政区构成不利影响的农村水利工程，应当经共同的上级水行政主管部门批准后方可动工。
事前手续条件分支
-/
def check_0499cfb75e65_20 : Rule := ⟨"兴建跨流域、跨行政区域的农村水利工程，或在行政区域边界地区兴建可能对相邻行政区构成不利影响的农村水利工程，", .prerequisite, "共同的上级水行政主管部门批准", .approval, "动工"⟩
theorem rule_0499cfb75e65_20 (e : Evidence) :
    review check_0499cfb75e65_20 e = .satisfied ↔ completed check_0499cfb75e65_20 e :=
  completed_iff check_0499cfb75e65_20 e
example : tests check_0499cfb75e65_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第二十五条（节选）　设立或者加入农民专业合作社联合社，应当经农民专业合作社成员大会同意。
必经手续要求
-/
def check_9b3e29d2d188_25 : Rule := ⟨"设立或者加入农民专业合作社联合社，", .duty, "农民专业合作社成员大会同意", .consent, ""⟩
theorem rule_9b3e29d2d188_25 (e : Evidence) :
    review check_9b3e29d2d188_25 e = .satisfied ↔ completed check_9b3e29d2d188_25 e :=
  completed_iff check_9b3e29d2d188_25 e
example : tests check_9b3e29d2d188_25 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第二十一条（节选）　占用道路以及其他公共场地开设集贸市场、摆摊经营或者进行商业宣传等活动的，应当经有关部门批准，
必经手续要求
-/
def check_fc175734a1ee_21 : Rule := ⟨"占用道路以及其他公共场地开设集贸市场、摆摊经营或者进行商业宣传等活动的，", .duty, "有关部门批准", .approval, ""⟩
theorem rule_fc175734a1ee_21 (e : Evidence) :
    review check_fc175734a1ee_21 e = .satisfied ↔ completed check_fc175734a1ee_21 e :=
  completed_iff check_fc175734a1ee_21 e
example : tests check_fc175734a1ee_21 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第六条（节选）　设立、合并或者撤销少数民族学校（班），必须经县级以上人民政府批准。
必经手续要求
-/
def check_6fad89b6f5e2_6 : Rule := ⟨"设立、合并或者撤销少数民族学校（班），", .duty, "县级以上人民政府批准", .approval, ""⟩
theorem rule_6fad89b6f5e2_6 (e : Evidence) :
    review check_6fad89b6f5e2_6 e = .satisfied ↔ completed check_6fad89b6f5e2_6 e :=
  completed_iff check_6fad89b6f5e2_6 e
example : tests check_6fad89b6f5e2_6 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第三十一条（节选）　村镇建设工程竣工后，应当按照国家和省的有关规定，经有关部门验收合格后，方可交付使用。
事前手续条件分支
-/
def check_19385eb33238_31 : Rule := ⟨"村镇建设工程竣工后，应当按照国家和省的有关规定，", .prerequisite, "有关部门验收合格", .acceptance, "交付使用"⟩
theorem rule_19385eb33238_31 (e : Evidence) :
    review check_19385eb33238_31 e = .satisfied ↔ completed check_19385eb33238_31 e :=
  completed_iff check_19385eb33238_31 e
example : tests check_19385eb33238_31 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第三十四条（节选）　在村镇规划区内的街道、广场、市场和车站等公共场所修建临时建筑物、构筑物和其他设施，必须经乡（镇）人民政府批准，
必经手续要求
-/
def check_19385eb33238_34 : Rule := ⟨"在村镇规划区内的街道、广场、市场和车站等公共场所修建临时建筑物、构筑物和其他设施，", .duty, "乡（镇）人民政府批准", .approval, ""⟩
theorem rule_19385eb33238_34 (e : Evidence) :
    review check_19385eb33238_34 e = .satisfied ↔ completed check_19385eb33238_34 e :=
  completed_iff check_19385eb33238_34 e
example : tests check_19385eb33238_34 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第二十三条（节选）　因科学研究等特殊需要，在禁渔区、禁渔期捕捞，或者使用禁用的渔具、捕捞方法，或者捕捞重点保护的渔业资源品种，或者进入渔业部门管理的国家级自然保护区核心区从事科学研究观测、调查活动，必须经省人民政府渔业行政主管部门批准。
必经手续要求
-/
def check_cd30c5ab4628_23 : Rule := ⟨"因科学研究等特殊需要，在禁渔区、禁渔期捕捞，或者使用禁用的渔具、捕捞方法，或者捕捞重点保护的渔业资源品种，或者进入渔业部门管理的国家级自然保护区核心区从事科学研究观测、调查活动，", .duty, "省人民政府渔业行政主管部门批准", .approval, ""⟩
theorem rule_cd30c5ab4628_23 (e : Evidence) :
    review check_cd30c5ab4628_23 e = .satisfied ↔ completed check_cd30c5ab4628_23 e :=
  completed_iff check_cd30c5ab4628_23 e
example : tests check_cd30c5ab4628_23 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第二十二条（节选）　建设工程施工影响燃气设施安全运行的，建设单位或者施工单位须经燃气经营企业同意，
必经手续要求
-/
def check_9211ee88d043_22 : Rule := ⟨"建设工程施工影响燃气设施安全运行的，建设单位或者施工单位", .duty, "燃气经营企业同意", .consent, ""⟩
theorem rule_9211ee88d043_22 (e : Evidence) :
    review check_9211ee88d043_22 e = .satisfied ↔ completed check_9211ee88d043_22 e :=
  completed_iff check_9211ee88d043_22 e
example : tests check_9211ee88d043_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第三十一条（节选）　采矿权人在采矿许可证有效期内或期满时，需要停办矿山企业或者关闭矿山的，应当在停办矿山企业或者关闭矿山之日前30日内向原采矿登记管理机关提出申请，经批准后方可停办矿山企业或者关闭矿山，
事前手续条件分支
-/
def check_14d6367da2ce_31 : Rule := ⟨"采矿权人在采矿许可证有效期内或期满时，需要停办矿山企业或者关闭矿山的，应当在停办矿山企业或者关闭矿山之日前30日内向原采矿登记管理机关提出申请，", .prerequisite, "批准", .approval, "停办矿山企业或者关闭矿山"⟩
theorem rule_14d6367da2ce_31 (e : Evidence) :
    review check_14d6367da2ce_31 e = .satisfied ↔ completed check_14d6367da2ce_31 e :=
  completed_iff check_14d6367da2ce_31 e
example : tests check_14d6367da2ce_31 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

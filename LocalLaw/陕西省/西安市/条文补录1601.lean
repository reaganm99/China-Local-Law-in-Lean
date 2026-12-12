import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第二十条（节选）　区县文物行政部门和开发区管理委员会应当完善一般不可移动文物登记、公布制度，
健全或完善事项
-/
def check_01dfc3440344_20 : Rule := ⟨.improve, "区县文物行政部门和开发区管理委员会", "一般不可移动文物登记、公布制度"⟩
theorem rule_01dfc3440344_20 (e : Evidence) :
    review check_01dfc3440344_20 e = .missing ↔ gap check_01dfc3440344_20 e :=
  gap_iff check_01dfc3440344_20 e
example : tests check_01dfc3440344_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第五条（节选）　市、区县人民政府应当将中等职业教育纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ab9b3469abc2_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "中等职业教育"⟩
theorem rule_ab9b3469abc2_5 (e : Evidence) :
    review check_ab9b3469abc2_5 e = .missing ↔ gap check_ab9b3469abc2_5 e :=
  gap_iff check_ab9b3469abc2_5 e
example : tests check_ab9b3469abc2_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第三十三条（节选）　企业与职工一方应当建立平等协商制度。
建立或设立事项
-/
def check_fbb1087d55a0_33 : Rule := ⟨.establish, "企业与职工一方", "平等协商制度"⟩
theorem rule_fbb1087d55a0_33 (e : Evidence) :
    review check_fbb1087d55a0_33 e = .missing ↔ gap check_fbb1087d55a0_33 e :=
  gap_iff check_fbb1087d55a0_33 e
example : tests check_fbb1087d55a0_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第二十三条（节选）　财政部门应当将本级财政供给单位的住房公积金列入同级财政预算，
纳入或列入事项
-/
def check_aa3fb0c3dd9d_23 : Rule := ⟨.includeIn "同级财政预算", "财政部门", "本级财政供给单位的住房公积金"⟩
theorem rule_aa3fb0c3dd9d_23 (e : Evidence) :
    review check_aa3fb0c3dd9d_23 e = .missing ↔ gap check_aa3fb0c3dd9d_23 e :=
  gap_iff check_aa3fb0c3dd9d_23 e
example : tests check_aa3fb0c3dd9d_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第五条（节选）　市、区县人民政府是发展公共汽车客运事业的责任主体，应当将公共汽车客运纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_deb1de553f84_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区县人民政府是发展公共汽车客运事业的责任主体，", "公共汽车客运"⟩
theorem rule_deb1de553f84_5 (e : Evidence) :
    review check_deb1de553f84_5 e = .missing ↔ gap check_deb1de553f84_5 e :=
  gap_iff check_deb1de553f84_5 e
example : tests check_deb1de553f84_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第五十四条（节选）　市、区县人民政府应当建立运营企业运营成本核算和补偿、补贴制度，
建立或设立事项
-/
def check_deb1de553f84_54 : Rule := ⟨.establish, "市、区县人民政府", "运营企业运营成本核算和补偿、补贴制度"⟩
theorem rule_deb1de553f84_54 (e : Evidence) :
    review check_deb1de553f84_54 e = .missing ↔ gap check_deb1de553f84_54 e :=
  gap_iff check_deb1de553f84_54 e
example : tests check_deb1de553f84_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第五条（节选）　市、区县人民政府应当将公园事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_429505fb179b_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "公园事业"⟩
theorem rule_429505fb179b_5 (e : Evidence) :
    review check_429505fb179b_5 e = .missing ↔ gap check_429505fb179b_5 e :=
  gap_iff check_429505fb179b_5 e
example : tests check_429505fb179b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第五条（节选）　市、区县人民政府应当将养老服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9d9c457ca49c_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "养老服务事业"⟩
theorem rule_9d9c457ca49c_5 (e : Evidence) :
    review check_9d9c457ca49c_5 e = .missing ↔ gap check_9d9c457ca49c_5 e :=
  gap_iff check_9d9c457ca49c_5 e
example : tests check_9d9c457ca49c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第十五条（节选）　市、区县人民政府应当制定政策措施，
制定文件
-/
def check_9d9c457ca49c_15 : Rule := ⟨.formulate, "市、区县人民政府", "政策措施"⟩
theorem rule_9d9c457ca49c_15 (e : Evidence) :
    review check_9d9c457ca49c_15 e = .missing ↔ gap check_9d9c457ca49c_15 e :=
  gap_iff check_9d9c457ca49c_15 e
example : tests check_9d9c457ca49c_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第四十七条（节选）　基层医疗卫生机构应当建立家庭医生签约服务机制，
建立或设立事项
-/
def check_9d9c457ca49c_47 : Rule := ⟨.establish, "基层医疗卫生机构", "家庭医生签约服务机制"⟩
theorem rule_9d9c457ca49c_47 (e : Evidence) :
    review check_9d9c457ca49c_47 e = .missing ↔ gap check_9d9c457ca49c_47 e :=
  gap_iff check_9d9c457ca49c_47 e
example : tests check_9d9c457ca49c_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第五十三条（节选）　市、区县人民政府应当建立养老服务人员岗位补助制度，
建立或设立事项
-/
def check_9d9c457ca49c_53 : Rule := ⟨.establish, "市、区县人民政府", "养老服务人员岗位补助制度"⟩
theorem rule_9d9c457ca49c_53 (e : Evidence) :
    review check_9d9c457ca49c_53 e = .missing ↔ gap check_9d9c457ca49c_53 e :=
  gap_iff check_9d9c457ca49c_53 e
example : tests check_9d9c457ca49c_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第五十五条（节选）　市、区县人民政府应当建立健全养老服务补贴制度。
建立与健全事项
-/
def check_9d9c457ca49c_55 : Rule := ⟨.both, "市、区县人民政府", "养老服务补贴制度"⟩
theorem rule_9d9c457ca49c_55 (e : Evidence) :
    review check_9d9c457ca49c_55 e = .missing ↔ gap check_9d9c457ca49c_55 e :=
  gap_iff check_9d9c457ca49c_55 e
example : tests check_9d9c457ca49c_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第五十七条（节选）　市、区县人民政府应当将养老服务纳入政府购买服务指导性目录，
纳入或列入事项
-/
def check_9d9c457ca49c_57 : Rule := ⟨.includeIn "政府购买服务指导性目录", "市、区县人民政府", "养老服务"⟩
theorem rule_9d9c457ca49c_57 (e : Evidence) :
    review check_9d9c457ca49c_57 e = .missing ↔ gap check_9d9c457ca49c_57 e :=
  gap_iff check_9d9c457ca49c_57 e
example : tests check_9d9c457ca49c_57 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第十一条（节选）　市、区县人民政府应当将反餐饮浪费工作纳入年度目标责任考核体系，
纳入或列入事项
-/
def check_c8d13dc5f9ba_11 : Rule := ⟨.includeIn "年度目标责任考核体系", "市、区县人民政府", "反餐饮浪费工作"⟩
theorem rule_c8d13dc5f9ba_11 (e : Evidence) :
    review check_c8d13dc5f9ba_11 e = .missing ↔ gap check_c8d13dc5f9ba_11 e :=
  gap_iff check_c8d13dc5f9ba_11 e
example : tests check_c8d13dc5f9ba_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第二十一条（节选）　学校、幼儿园、教育培训机构应当将反餐饮浪费纳入教育教学内容，
纳入或列入事项
-/
def check_c8d13dc5f9ba_21 : Rule := ⟨.includeIn "教育教学内容", "学校、幼儿园、教育培训机构", "反餐饮浪费"⟩
theorem rule_c8d13dc5f9ba_21 (e : Evidence) :
    review check_c8d13dc5f9ba_21 e = .missing ↔ gap check_c8d13dc5f9ba_21 e :=
  gap_iff check_c8d13dc5f9ba_21 e
example : tests check_c8d13dc5f9ba_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第二十七条（节选）　商务、市场监管、教育、卫生健康、文化旅游、网信、机关事务等部门应当建立健全反餐饮浪费监督管理协作联动机制，
建立与健全事项
-/
def check_c8d13dc5f9ba_27 : Rule := ⟨.both, "商务、市场监管、教育、卫生健康、文化旅游、网信、机关事务等部门", "反餐饮浪费监督管理协作联动机制"⟩
theorem rule_c8d13dc5f9ba_27 (e : Evidence) :
    review check_c8d13dc5f9ba_27 e = .missing ↔ gap check_c8d13dc5f9ba_27 e :=
  gap_iff check_c8d13dc5f9ba_27 e
example : tests check_c8d13dc5f9ba_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第六条（节选）　各级人民政府对遗址保护管理应当建立领导责任制，
建立或设立事项
-/
def check_ae25c5f531da_6 : Rule := ⟨.establish, "各级人民政府对遗址保护管理", "领导责任制"⟩
theorem rule_ae25c5f531da_6 (e : Evidence) :
    review check_ae25c5f531da_6 e = .missing ↔ gap check_ae25c5f531da_6 e :=
  gap_iff check_ae25c5f531da_6 e
example : tests check_ae25c5f531da_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第十六条（节选）　市、区县人民政府应当建立土地储备专项资金。
建立或设立事项
-/
def check_24c136789d16_16 : Rule := ⟨.establish, "市、区县人民政府", "土地储备专项资金"⟩
theorem rule_24c136789d16_16 (e : Evidence) :
    review check_24c136789d16_16 e = .missing ↔ gap check_24c136789d16_16 e :=
  gap_iff check_24c136789d16_16 e
example : tests check_24c136789d16_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第五条（节选）　应当将地下水保护、节约、监测等基础设施建设纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_c565a1d273ee_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "", "地下水保护、节约、监测等基础设施建设"⟩
theorem rule_c565a1d273ee_5 (e : Evidence) :
    review check_c565a1d273ee_5 e = .missing ↔ gap check_c565a1d273ee_5 e :=
  gap_iff check_c565a1d273ee_5 e
example : tests check_c565a1d273ee_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第五条（节选）　市、区、县人民政府应当将城乡建设档案事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9c186aef0df5_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区、县人民政府", "城乡建设档案事业"⟩
theorem rule_9c186aef0df5_5 (e : Evidence) :
    review check_9c186aef0df5_5 e = .missing ↔ gap check_9c186aef0df5_5 e :=
  gap_iff check_9c186aef0df5_5 e
example : tests check_9c186aef0df5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第十四条（节选）　从事城乡规划、建设、管理的单位和个人，应当建立健全档案管理制度，
建立与健全事项
-/
def check_9c186aef0df5_14 : Rule := ⟨.both, "从事城乡规划、建设、管理的单位和个人，", "档案管理制度"⟩
theorem rule_9c186aef0df5_14 (e : Evidence) :
    review check_9c186aef0df5_14 e = .missing ↔ gap check_9c186aef0df5_14 e :=
  gap_iff check_9c186aef0df5_14 e
example : tests check_9c186aef0df5_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第三十二条（节选）　城建档案馆应当建立健全城乡建设档案的保护、利用等管理制度，
建立与健全事项
-/
def check_9c186aef0df5_32 : Rule := ⟨.both, "城建档案馆", "城乡建设档案的保护、利用等管理制度"⟩
theorem rule_9c186aef0df5_32 (e : Evidence) :
    review check_9c186aef0df5_32 e = .missing ↔ gap check_9c186aef0df5_32 e :=
  gap_iff check_9c186aef0df5_32 e
example : tests check_9c186aef0df5_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第六条（节选）　市、区县人民政府应当将城市公共供水设施的建设、改造纳入城市基础设施建设计划，
纳入或列入事项
-/
def check_ae05c865e4a8_6 : Rule := ⟨.includeIn "城市基础设施建设计划", "市、区县人民政府", "城市公共供水设施的建设、改造"⟩
theorem rule_ae05c865e4a8_6 (e : Evidence) :
    review check_ae05c865e4a8_6 e = .missing ↔ gap check_ae05c865e4a8_6 e :=
  gap_iff check_ae05c865e4a8_6 e
example : tests check_ae05c865e4a8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第五条（节选）　市、区县人民政府应当将房屋使用安全管理所需经费纳入财政预算。
纳入或列入事项
-/
def check_6308d9e71cf0_5 : Rule := ⟨.includeIn "财政预算", "市、区县人民政府", "房屋使用安全管理所需经费"⟩
theorem rule_6308d9e71cf0_5 (e : Evidence) :
    review check_6308d9e71cf0_5 e = .missing ↔ gap check_6308d9e71cf0_5 e :=
  gap_iff check_6308d9e71cf0_5 e
example : tests check_6308d9e71cf0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第四十二条（节选）　市、区县人民政府应当建立健全房屋使用安全工作协调机制，
建立与健全事项
-/
def check_6308d9e71cf0_42 : Rule := ⟨.both, "市、区县人民政府", "房屋使用安全工作协调机制"⟩
theorem rule_6308d9e71cf0_42 (e : Evidence) :
    review check_6308d9e71cf0_42 e = .missing ↔ gap check_6308d9e71cf0_42 e :=
  gap_iff check_6308d9e71cf0_42 e
example : tests check_6308d9e71cf0_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第三十九条（节选）　城市管理部门、资源规划主管部门应当建立健全信息共享、工作联动协作机制，
建立与健全事项
-/
def check_b6800c02fabb_39 : Rule := ⟨.both, "城市管理部门、资源规划主管部门", "信息共享、工作联动协作机制"⟩
theorem rule_b6800c02fabb_39 (e : Evidence) :
    review check_b6800c02fabb_39 e = .missing ↔ gap check_b6800c02fabb_39 e :=
  gap_iff check_b6800c02fabb_39 e
example : tests check_b6800c02fabb_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第四十条（节选）　城市管理部门应当建立投诉举报制度，
建立或设立事项
-/
def check_b6800c02fabb_40 : Rule := ⟨.establish, "城市管理部门", "投诉举报制度"⟩
theorem rule_b6800c02fabb_40 (e : Evidence) :
    review check_b6800c02fabb_40 e = .missing ↔ gap check_b6800c02fabb_40 e :=
  gap_iff check_b6800c02fabb_40 e
example : tests check_b6800c02fabb_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第十三条（节选）　建设单位必须建立安全质量管理制度，
建立或设立事项
-/
def check_8b2372de0ece_13 : Rule := ⟨.establish, "建设单位", "安全质量管理制度"⟩
theorem rule_8b2372de0ece_13 (e : Evidence) :
    review check_8b2372de0ece_13 e = .missing ↔ gap check_8b2372de0ece_13 e :=
  gap_iff check_8b2372de0ece_13 e
example : tests check_8b2372de0ece_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第六条（节选）　市、区县人民政府和开发区管理委员会应当建立健全大气环境保护目标责任考核评价制度，
建立与健全事项
-/
def check_cb6296618fdc_6 : Rule := ⟨.both, "市、区县人民政府和开发区管理委员会", "大气环境保护目标责任考核评价制度"⟩
theorem rule_cb6296618fdc_6 (e : Evidence) :
    review check_cb6296618fdc_6 e = .missing ↔ gap check_cb6296618fdc_6 e :=
  gap_iff check_cb6296618fdc_6 e
example : tests check_cb6296618fdc_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第三十二条（节选）　市、区县人民政府和开发区管理委员会应当将重污染天气应对纳入突发事件应急管理体系，
纳入或列入事项
-/
def check_cb6296618fdc_32 : Rule := ⟨.includeIn "突发事件应急管理体系", "市、区县人民政府和开发区管理委员会", "重污染天气应对"⟩
theorem rule_cb6296618fdc_32 (e : Evidence) :
    review check_cb6296618fdc_32 e = .missing ↔ gap check_cb6296618fdc_32 e :=
  gap_iff check_cb6296618fdc_32 e
example : tests check_cb6296618fdc_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第四十一条（节选）　市、区县人民政府应当编制供热专项规划，
编制文件
-/
def check_cb6296618fdc_41 : Rule := ⟨.compile, "市、区县人民政府", "供热专项规划"⟩
theorem rule_cb6296618fdc_41 (e : Evidence) :
    review check_cb6296618fdc_41 e = .missing ↔ gap check_cb6296618fdc_41 e :=
  gap_iff check_cb6296618fdc_41 e
example : tests check_cb6296618fdc_41 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第十五条（节选）　建筑垃圾运输人应当建立健全建筑垃圾运输车辆安全管理、驾驶人培训、车辆清运规范服务制度，
建立与健全事项
-/
def check_d115a318d2bd_15 : Rule := ⟨.both, "建筑垃圾运输人", "建筑垃圾运输车辆安全管理、驾驶人培训、车辆清运规范服务制度"⟩
theorem rule_d115a318d2bd_15 (e : Evidence) :
    review check_d115a318d2bd_15 e = .missing ↔ gap check_d115a318d2bd_15 e :=
  gap_iff check_d115a318d2bd_15 e
example : tests check_d115a318d2bd_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第三十一条（节选）　市、区县人民政府应当将建筑垃圾综合利用项目列入科技发展规划和高新技术产业发展规划，
纳入或列入事项
-/
def check_d115a318d2bd_31 : Rule := ⟨.includeIn "科技发展规划和高新技术产业发展规划", "市、区县人民政府", "建筑垃圾综合利用项目"⟩
theorem rule_d115a318d2bd_31 (e : Evidence) :
    review check_d115a318d2bd_31 e = .missing ↔ gap check_d115a318d2bd_31 e :=
  gap_iff check_d115a318d2bd_31 e
example : tests check_d115a318d2bd_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第四十五条（节选）　户外广告设置行政主管部门应当建立户外广告设置巡查制度，
建立或设立事项
-/
def check_99a294d7202d_45 : Rule := ⟨.establish, "户外广告设置行政主管部门", "户外广告设置巡查制度"⟩
theorem rule_99a294d7202d_45 (e : Evidence) :
    review check_99a294d7202d_45 e = .missing ↔ gap check_99a294d7202d_45 e :=
  gap_iff check_99a294d7202d_45 e
example : tests check_99a294d7202d_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第五条（节选）　市、区县人民政府和开发区管理委员会应当建立扬尘污染防治长效管理和资金投入保障机制，
建立或设立事项
-/
def check_725e4391ea74_5 : Rule := ⟨.establish, "市、区县人民政府和开发区管理委员会", "扬尘污染防治长效管理和资金投入保障机制"⟩
theorem rule_725e4391ea74_5 (e : Evidence) :
    review check_725e4391ea74_5 e = .missing ↔ gap check_725e4391ea74_5 e :=
  gap_iff check_725e4391ea74_5 e
example : tests check_725e4391ea74_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第七条（节选）　市、区县人民政府和开发区管理委员会、重点扬尘污染源责任人应当制定扬尘污染防治应急预案。
制定文件
-/
def check_725e4391ea74_7 : Rule := ⟨.formulate, "市、区县人民政府和开发区管理委员会、重点扬尘污染源责任人", "扬尘污染防治应急预案"⟩
theorem rule_725e4391ea74_7 (e : Evidence) :
    review check_725e4391ea74_7 e = .missing ↔ gap check_725e4391ea74_7 e :=
  gap_iff check_725e4391ea74_7 e
example : tests check_725e4391ea74_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第十四条（节选）　建设项目监理单位应当将扬尘污染防治纳入工程监理范围，
纳入或列入事项
-/
def check_725e4391ea74_14 : Rule := ⟨.includeIn "工程监理范围", "建设项目监理单位", "扬尘污染防治"⟩
theorem rule_725e4391ea74_14 (e : Evidence) :
    review check_725e4391ea74_14 e = .missing ↔ gap check_725e4391ea74_14 e :=
  gap_iff check_725e4391ea74_14 e
example : tests check_725e4391ea74_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第三十九条（节选）　对停用的采矿、采砂、采石和其他矿产、取土用地，应当制定生态恢复计划，
制定文件
-/
def check_725e4391ea74_39 : Rule := ⟨.formulate, "对停用的采矿、采砂、采石和其他矿产、取土用地，", "生态恢复计划"⟩
theorem rule_725e4391ea74_39 (e : Evidence) :
    review check_725e4391ea74_39 e = .missing ↔ gap check_725e4391ea74_39 e :=
  gap_iff check_725e4391ea74_39 e
example : tests check_725e4391ea74_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第六条（节选）　水泥、预拌混凝土和预拌砂浆生产企业应当建立健全质量保证体系，
建立与健全事项
-/
def check_dda4074896c1_6 : Rule := ⟨.both, "水泥、预拌混凝土和预拌砂浆生产企业", "质量保证体系"⟩
theorem rule_dda4074896c1_6 (e : Evidence) :
    review check_dda4074896c1_6 e = .missing ↔ gap check_dda4074896c1_6 e :=
  gap_iff check_dda4074896c1_6 e
example : tests check_dda4074896c1_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第四条（节选）　市、区县人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b941546247ee_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "文明行为促进工作"⟩
theorem rule_b941546247ee_4 (e : Evidence) :
    review check_b941546247ee_4 e = .missing ↔ gap check_b941546247ee_4 e :=
  gap_iff check_b941546247ee_4 e
example : tests check_b941546247ee_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第三十一条（节选）　市、区县精神文明建设指导委员会和开发区管理委员会应当建立文明行为促进工作联席会议制度，
建立或设立事项
-/
def check_b941546247ee_31 : Rule := ⟨.establish, "市、区县精神文明建设指导委员会和开发区管理委员会", "文明行为促进工作联席会议制度"⟩
theorem rule_b941546247ee_31 (e : Evidence) :
    review check_b941546247ee_31 e = .missing ↔ gap check_b941546247ee_31 e :=
  gap_iff check_b941546247ee_31 e
example : tests check_b941546247ee_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第三十八条（节选）　各窗口服务行业、单位应当制定相关文明行为规范，
制定文件
-/
def check_b941546247ee_38 : Rule := ⟨.formulate, "各窗口服务行业、单位", "相关文明行为规范"⟩
theorem rule_b941546247ee_38 (e : Evidence) :
    review check_b941546247ee_38 e = .missing ↔ gap check_b941546247ee_38 e :=
  gap_iff check_b941546247ee_38 e
example : tests check_b941546247ee_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第四十二条（节选）　市、区县人民政府和开发区管理委员会应当建立健全文明行为促进工作目标责任制和考核制度。
建立与健全事项
-/
def check_b941546247ee_42 : Rule := ⟨.both, "市、区县人民政府和开发区管理委员会", "文明行为促进工作目标责任制和考核制度"⟩
theorem rule_b941546247ee_42 (e : Evidence) :
    review check_b941546247ee_42 e = .missing ↔ gap check_b941546247ee_42 e :=
  gap_iff check_b941546247ee_42 e
example : tests check_b941546247ee_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第四条（节选）　市、区县人民政府应当把旅游业的发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_14146639e4df_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "旅游业的发展"⟩
theorem rule_14146639e4df_4 (e : Evidence) :
    review check_14146639e4df_4 e = .missing ↔ gap check_14146639e4df_4 e :=
  gap_iff check_14146639e4df_4 e
example : tests check_14146639e4df_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第五十二条（节选）　市、区县人民政府和开发区管理委员会应当制定乡村旅游扶持政策，
制定文件
-/
def check_14146639e4df_52 : Rule := ⟨.formulate, "市、区县人民政府和开发区管理委员会", "乡村旅游扶持政策"⟩
theorem rule_14146639e4df_52 (e : Evidence) :
    review check_14146639e4df_52 e = .missing ↔ gap check_14146639e4df_52 e :=
  gap_iff check_14146639e4df_52 e
example : tests check_14146639e4df_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第十三条（节选）　市、区县人民政府应当将政府投资和扶持社会资本建设的公共停车场所需资金纳入同级财政预算。
纳入或列入事项
-/
def check_e298ba20766e_13 : Rule := ⟨.includeIn "同级财政预算", "市、区县人民政府", "政府投资和扶持社会资本建设的公共停车场所需资金"⟩
theorem rule_e298ba20766e_13 (e : Evidence) :
    review check_e298ba20766e_13 e = .missing ↔ gap check_e298ba20766e_13 e :=
  gap_iff check_e298ba20766e_13 e
example : tests check_e298ba20766e_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第三十九条（节选）　公共停车场、向社会提供经营服务的专用停车场的经营单位，应当将停车信息纳入本市停车信息管理服务系统，
纳入或列入事项
-/
def check_e298ba20766e_39 : Rule := ⟨.includeIn "本市停车信息管理服务系统", "公共停车场、向社会提供经营服务的专用停车场的经营单位，", "停车信息"⟩
theorem rule_e298ba20766e_39 (e : Evidence) :
    review check_e298ba20766e_39 e = .missing ↔ gap check_e298ba20766e_39 e :=
  gap_iff check_e298ba20766e_39 e
example : tests check_e298ba20766e_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第十二条（节选）　村庄建设应当制定建设方案，
制定文件
-/
def check_d93acc19c5bc_12 : Rule := ⟨.formulate, "村庄建设", "建设方案"⟩
theorem rule_d93acc19c5bc_12 (e : Evidence) :
    review check_d93acc19c5bc_12 e = .missing ↔ gap check_d93acc19c5bc_12 e :=
  gap_iff check_d93acc19c5bc_12 e
example : tests check_d93acc19c5bc_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第十六条（节选）　历史文化名镇、名村应当编制保护性专项规划，
编制文件
-/
def check_d93acc19c5bc_16 : Rule := ⟨.compile, "历史文化名镇、名村", "保护性专项规划"⟩
theorem rule_d93acc19c5bc_16 (e : Evidence) :
    review check_d93acc19c5bc_16 e = .missing ↔ gap check_d93acc19c5bc_16 e :=
  gap_iff check_d93acc19c5bc_16 e
example : tests check_d93acc19c5bc_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第六条（节选）　市、区县人民政府应当把档案事业的建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_99e3e5a0c876_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "档案事业的建设"⟩
theorem rule_99e3e5a0c876_6 (e : Evidence) :
    review check_99e3e5a0c876_6 e = .missing ↔ gap check_99e3e5a0c876_6 e :=
  gap_iff check_99e3e5a0c876_6 e
example : tests check_99e3e5a0c876_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第三十六条（节选）　档案馆应当建立档案信息网络和馆藏档案资料数据库，
建立或设立事项
-/
def check_99e3e5a0c876_36 : Rule := ⟨.establish, "档案馆", "档案信息网络和馆藏档案资料数据库"⟩
theorem rule_99e3e5a0c876_36 (e : Evidence) :
    review check_99e3e5a0c876_36 e = .missing ↔ gap check_99e3e5a0c876_36 e :=
  gap_iff check_99e3e5a0c876_36 e
example : tests check_99e3e5a0c876_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第五条（节选）　市、区县人民政府应当将民用建筑节能工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_954c46650cc6_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "民用建筑节能工作"⟩
theorem rule_954c46650cc6_5 (e : Evidence) :
    review check_954c46650cc6_5 e = .missing ↔ gap check_954c46650cc6_5 e :=
  gap_iff check_954c46650cc6_5 e
example : tests check_954c46650cc6_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第六条（节选）　市、区县人民政府应当将民用建筑节能纳入节能目标考核，
纳入或列入事项
-/
def check_954c46650cc6_6 : Rule := ⟨.includeIn "节能目标考核", "市、区县人民政府", "民用建筑节能"⟩
theorem rule_954c46650cc6_6 (e : Evidence) :
    review check_954c46650cc6_6 e = .missing ↔ gap check_954c46650cc6_6 e :=
  gap_iff check_954c46650cc6_6 e
example : tests check_954c46650cc6_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第四十一条（节选）　获得绿色建筑评价标识建筑的物业管理单位，应当建立符合绿色建筑特点的物业管理制度，
建立或设立事项
-/
def check_954c46650cc6_41 : Rule := ⟨.establish, "获得绿色建筑评价标识建筑的物业管理单位，", "符合绿色建筑特点的物业管理制度"⟩
theorem rule_954c46650cc6_41 (e : Evidence) :
    review check_954c46650cc6_41 e = .missing ↔ gap check_954c46650cc6_41 e :=
  gap_iff check_954c46650cc6_41 e
example : tests check_954c46650cc6_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第四条（节选）　市、区县人民政府应当将水环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_13c7196527c7_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "水环境保护工作"⟩
theorem rule_13c7196527c7_4 (e : Evidence) :
    review check_13c7196527c7_4 e = .missing ↔ gap check_13c7196527c7_4 e :=
  gap_iff check_13c7196527c7_4 e
example : tests check_13c7196527c7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第九条（节选）　市、区县人民政府应当将湿地保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_216763adea20_9 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "湿地保护"⟩
theorem rule_216763adea20_9 (e : Evidence) :
    review check_216763adea20_9 e = .missing ↔ gap check_216763adea20_9 e :=
  gap_iff check_216763adea20_9 e
example : tests check_216763adea20_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第十九条（节选）　市、区县人民政府应当完善湿地保护管理制度、科学保护湿地生态系统，
健全或完善事项
-/
def check_216763adea20_19 : Rule := ⟨.improve, "市、区县人民政府", "湿地保护管理制度、科学保护湿地生态系统"⟩
theorem rule_216763adea20_19 (e : Evidence) :
    review check_216763adea20_19 e = .missing ↔ gap check_216763adea20_19 e :=
  gap_iff check_216763adea20_19 e
example : tests check_216763adea20_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第四十四条（节选）　市、区县人民政府应当建立和完善湿地保护工作综合考核制度，
建立与健全事项
-/
def check_216763adea20_44 : Rule := ⟨.both, "市、区县人民政府", "湿地保护工作综合考核制度"⟩
theorem rule_216763adea20_44 (e : Evidence) :
    review check_216763adea20_44 e = .missing ↔ gap check_216763adea20_44 e :=
  gap_iff check_216763adea20_44 e
example : tests check_216763adea20_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第二十条（节选）　西安浐灞国际港管理委员会应当建立动态监测检查制度，
建立或设立事项
-/
def check_fb8aa0af7602_20 : Rule := ⟨.establish, "西安浐灞国际港管理委员会", "动态监测检查制度"⟩
theorem rule_fb8aa0af7602_20 (e : Evidence) :
    review check_fb8aa0af7602_20 e = .missing ↔ gap check_fb8aa0af7602_20 e :=
  gap_iff check_fb8aa0af7602_20 e
example : tests check_fb8aa0af7602_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第三十三条（节选）　管道燃气经营企业应当建立健全燃气用户安全档案，
建立与健全事项
-/
def check_4e370f67cd8c_33 : Rule := ⟨.both, "管道燃气经营企业", "燃气用户安全档案"⟩
theorem rule_4e370f67cd8c_33 (e : Evidence) :
    review check_4e370f67cd8c_33 e = .missing ↔ gap check_4e370f67cd8c_33 e :=
  gap_iff check_4e370f67cd8c_33 e
example : tests check_4e370f67cd8c_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第四十条（节选）　单位燃气用户应当建立健全燃气安全管理制度，
建立与健全事项
-/
def check_4e370f67cd8c_40 : Rule := ⟨.both, "单位燃气用户", "燃气安全管理制度"⟩
theorem rule_4e370f67cd8c_40 (e : Evidence) :
    review check_4e370f67cd8c_40 e = .missing ↔ gap check_4e370f67cd8c_40 e :=
  gap_iff check_4e370f67cd8c_40 e
example : tests check_4e370f67cd8c_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第二十六条（节选）　业主委员会应当建立印章管理制度，
建立或设立事项
-/
def check_299bd6a0a564_26 : Rule := ⟨.establish, "业主委员会", "印章管理制度"⟩
theorem rule_299bd6a0a564_26 (e : Evidence) :
    review check_299bd6a0a564_26 e = .missing ↔ gap check_299bd6a0a564_26 e :=
  gap_iff check_299bd6a0a564_26 e
example : tests check_299bd6a0a564_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第三十八条（节选）　业主大会应当建立规范的财务管理制度。
建立或设立事项
-/
def check_299bd6a0a564_38 : Rule := ⟨.establish, "业主大会", "规范的财务管理制度"⟩
theorem rule_299bd6a0a564_38 (e : Evidence) :
    review check_299bd6a0a564_38 e = .missing ↔ gap check_299bd6a0a564_38 e :=
  gap_iff check_299bd6a0a564_38 e
example : tests check_299bd6a0a564_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第九十三条（节选）　市、区县人民政府应当建立和完善物业管理工作综合考核制度，
建立与健全事项
-/
def check_299bd6a0a564_93 : Rule := ⟨.both, "市、区县人民政府", "物业管理工作综合考核制度"⟩
theorem rule_299bd6a0a564_93 (e : Evidence) :
    review check_299bd6a0a564_93 e = .missing ↔ gap check_299bd6a0a564_93 e :=
  gap_iff check_299bd6a0a564_93 e
example : tests check_299bd6a0a564_93 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第七条（节选）　教育主管部门应当将血液和献血的科学知识纳入学校健康教育内容。
纳入或列入事项
-/
def check_9bda1af5ee4e_7 : Rule := ⟨.includeIn "学校健康教育内容", "教育主管部门", "血液和献血的科学知识"⟩
theorem rule_9bda1af5ee4e_7 (e : Evidence) :
    review check_9bda1af5ee4e_7 e = .missing ↔ gap check_9bda1af5ee4e_7 e :=
  gap_iff check_9bda1af5ee4e_7 e
example : tests check_9bda1af5ee4e_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第二十五条（节选）　施工单位应当制定包括施工设备使用、施工时段安排、安装噪声污染防治设施等内容的施工噪声防治方案，
制定文件
-/
def check_0ca721803c3d_25 : Rule := ⟨.formulate, "施工单位", "包括施工设备使用、施工时段安排、安装噪声污染防治设施等内容的施工噪声防治方案"⟩
theorem rule_0ca721803c3d_25 (e : Evidence) :
    review check_0ca721803c3d_25 e = .missing ↔ gap check_0ca721803c3d_25 e :=
  gap_iff check_0ca721803c3d_25 e
example : tests check_0ca721803c3d_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第四十条（节选）　生态环境、公安、城管等行政管理部门应当建立健全信息共享、工作联动协作机制，
建立与健全事项
-/
def check_0ca721803c3d_40 : Rule := ⟨.both, "生态环境、公安、城管等行政管理部门", "信息共享、工作联动协作机制"⟩
theorem rule_0ca721803c3d_40 (e : Evidence) :
    review check_0ca721803c3d_40 e = .missing ↔ gap check_0ca721803c3d_40 e :=
  gap_iff check_0ca721803c3d_40 e
example : tests check_0ca721803c3d_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第五十六条（节选）　市、区县人民政府应当将生活垃圾分类管理工作纳入年度目标责任考核体系，
纳入或列入事项
-/
def check_bd90f033091b_56 : Rule := ⟨.includeIn "年度目标责任考核体系", "市、区县人民政府", "生活垃圾分类管理工作"⟩
theorem rule_bd90f033091b_56 (e : Evidence) :
    review check_bd90f033091b_56 e = .missing ↔ gap check_bd90f033091b_56 e :=
  gap_iff check_bd90f033091b_56 e
example : tests check_bd90f033091b_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第五十八条（节选）　城市管理部门、镇人民政府、街道办事处应当建立和完善生活垃圾分类工作的监督检查制度，
建立与健全事项
-/
def check_bd90f033091b_58 : Rule := ⟨.both, "城市管理部门、镇人民政府、街道办事处", "生活垃圾分类工作的监督检查制度"⟩
theorem rule_bd90f033091b_58 (e : Evidence) :
    review check_bd90f033091b_58 e = .missing ↔ gap check_bd90f033091b_58 e :=
  gap_iff check_bd90f033091b_58 e
example : tests check_bd90f033091b_58 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第六十条（节选）　市场监管、生态环境等部门应当将厨余垃圾的排放和流向纳入对餐饮经营场所的日常监督管理范围，
纳入或列入事项
-/
def check_bd90f033091b_60 : Rule := ⟨.includeIn "对餐饮经营场所的日常监督管理范围", "市场监管、生态环境等部门", "厨余垃圾的排放和流向"⟩
theorem rule_bd90f033091b_60 (e : Evidence) :
    review check_bd90f033091b_60 e = .missing ↔ gap check_bd90f033091b_60 e :=
  gap_iff check_bd90f033091b_60 e
example : tests check_bd90f033091b_60 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第四条（节选）　市、区县人民政府应当将知识产权保护和促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_37092a90541d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "知识产权保护和促进工作"⟩
theorem rule_37092a90541d_4 (e : Evidence) :
    review check_37092a90541d_4 e = .missing ↔ gap check_37092a90541d_4 e :=
  gap_iff check_37092a90541d_4 e
example : tests check_37092a90541d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第五条（节选）　市、区、县人民政府应当把社会急救医疗事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_c93f040a9dc9_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区、县人民政府", "社会急救医疗事业"⟩
theorem rule_c93f040a9dc9_5 (e : Evidence) :
    review check_c93f040a9dc9_5 e = .missing ↔ gap check_c93f040a9dc9_5 e :=
  gap_iff check_c93f040a9dc9_5 e
example : tests check_c93f040a9dc9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第三十三条（节选）　国有资产监督管理机构以及其他履行出资人职责的部门和机构，应当完善以鼓励科技创新为导向的国有企业经营业绩考核评价机制，
健全或完善事项
-/
def check_545fe7bb1520_33 : Rule := ⟨.improve, "国有资产监督管理机构以及其他履行出资人职责的部门和机构，", "以鼓励科技创新为导向的国有企业经营业绩考核评价机制"⟩
theorem rule_545fe7bb1520_33 (e : Evidence) :
    review check_545fe7bb1520_33 e = .missing ↔ gap check_545fe7bb1520_33 e :=
  gap_iff check_545fe7bb1520_33 e
example : tests check_545fe7bb1520_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四十九条（节选）　市、区县人民政府应当建立财政性科技资金投入稳步增长机制，
建立或设立事项
-/
def check_545fe7bb1520_49 : Rule := ⟨.establish, "市、区县人民政府", "财政性科技资金投入稳步增长机制"⟩
theorem rule_545fe7bb1520_49 (e : Evidence) :
    review check_545fe7bb1520_49 e = .missing ↔ gap check_545fe7bb1520_49 e :=
  gap_iff check_545fe7bb1520_49 e
example : tests check_545fe7bb1520_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第二十一条（节选）　市、相关区县人民政府应当将秦岭生态环境保护工作纳入年度目标责任考核体系，
纳入或列入事项
-/
def check_d3c2dd0ec7f5_21 : Rule := ⟨.includeIn "年度目标责任考核体系", "市、相关区县人民政府", "秦岭生态环境保护工作"⟩
theorem rule_d3c2dd0ec7f5_21 (e : Evidence) :
    review check_d3c2dd0ec7f5_21 e = .missing ↔ gap check_d3c2dd0ec7f5_21 e :=
  gap_iff check_d3c2dd0ec7f5_21 e
example : tests check_d3c2dd0ec7f5_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第七十九条（节选）　市人民政府应当完善移民搬迁安置补偿制度，
健全或完善事项
-/
def check_d3c2dd0ec7f5_79 : Rule := ⟨.improve, "市人民政府", "移民搬迁安置补偿制度"⟩
theorem rule_d3c2dd0ec7f5_79 (e : Evidence) :
    review check_d3c2dd0ec7f5_79 e = .missing ↔ gap check_d3c2dd0ec7f5_79 e :=
  gap_iff check_d3c2dd0ec7f5_79 e
example : tests check_d3c2dd0ec7f5_79 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第二十五条（节选）　新建、改建、扩建建设项目，建设单位应当制定节约用水措施方案，
制定文件
-/
def check_4cd559c5f47e_25 : Rule := ⟨.formulate, "新建、改建、扩建建设项目，建设单位", "节约用水措施方案"⟩
theorem rule_4cd559c5f47e_25 (e : Evidence) :
    review check_4cd559c5f47e_25 e = .missing ↔ gap check_4cd559c5f47e_25 e :=
  gap_iff check_4cd559c5f47e_25 e
example : tests check_4cd559c5f47e_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第五条（节选）　学校应当将道路交通安全教育纳入法制教育的内容。
纳入或列入事项
-/
def check_7a974c3dd5b4_5 : Rule := ⟨.includeIn "法制教育的内容", "学校", "道路交通安全教育"⟩
theorem rule_7a974c3dd5b4_5 (e : Evidence) :
    review check_7a974c3dd5b4_5 e = .missing ↔ gap check_7a974c3dd5b4_5 e :=
  gap_iff check_7a974c3dd5b4_5 e
example : tests check_7a974c3dd5b4_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第六条（节选）　市、区县人民政府应当将集中供热事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e4c0864c3966_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "集中供热事业"⟩
theorem rule_e4c0864c3966_6 (e : Evidence) :
    review check_e4c0864c3966_6 e = .missing ↔ gap check_e4c0864c3966_6 e :=
  gap_iff check_e4c0864c3966_6 e
example : tests check_e4c0864c3966_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第九条（节选）　市、区县人民政府和开发区管理委员会应当设立集中供热专项资金，
建立或设立事项
-/
def check_e4c0864c3966_9 : Rule := ⟨.establish, "市、区县人民政府和开发区管理委员会", "集中供热专项资金"⟩
theorem rule_e4c0864c3966_9 (e : Evidence) :
    review check_e4c0864c3966_9 e = .missing ↔ gap check_e4c0864c3966_9 e :=
  gap_iff check_e4c0864c3966_9 e
example : tests check_e4c0864c3966_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第二十一条（节选）　市政府预算执行中遇有特殊情况需要进行预算调整时，应当编制预算调整方案，
编制文件
-/
def check_e4794d8d1fb3_21 : Rule := ⟨.compile, "市政府预算执行中遇有特殊情况需要进行预算调整时，", "预算调整方案"⟩
theorem rule_e4794d8d1fb3_21 (e : Evidence) :
    review check_e4794d8d1fb3_21 e = .missing ↔ gap check_e4794d8d1fb3_21 e :=
  gap_iff check_e4794d8d1fb3_21 e
example : tests check_e4794d8d1fb3_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

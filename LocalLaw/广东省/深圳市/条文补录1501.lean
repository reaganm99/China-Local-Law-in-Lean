import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第三十六条（节选）　鼓励大型活动的承办者为参与活动的公众购买人身意外伤害保险。
鼓励事项
-/
def check_622b7411ad0a_36 : Rule := ⟨.encourage, "", none, "大型活动的承办者为参与活动的公众购买人身意外伤害保险"⟩
theorem rule_622b7411ad0a_36 (e : Evidence) (c : Claim) :
    review check_622b7411ad0a_36 e c = .matchesText ↔ applies check_622b7411ad0a_36 e c :=
  matches_iff check_622b7411ad0a_36 e c
example : tests check_622b7411ad0a_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第八条（节选）　鼓励符合条件的社会工作者、志愿者担任人民调解员或者参与人民调解工作。
鼓励事项
-/
def check_121760d8b423_8 : Rule := ⟨.encourage, "", some "符合条件的", "社会工作者、志愿者担任人民调解员或者参与人民调解工作"⟩
theorem rule_121760d8b423_8 (e : Evidence) (c : Claim) :
    review check_121760d8b423_8 e c = .matchesText ↔ applies check_121760d8b423_8 e c :=
  matches_iff check_121760d8b423_8 e c
example : tests check_121760d8b423_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第八条（节选）　鼓励建筑废弃物减排与回收利用新技术、新工艺、新材料、新设备的研究、开发和使用。
鼓励事项
-/
def check_520bbccb31f3_8 : Rule := ⟨.encourage, "", none, "建筑废弃物减排与回收利用新技术、新工艺、新材料、新设备的研究、开发和使用"⟩
theorem rule_520bbccb31f3_8 (e : Evidence) (c : Claim) :
    review check_520bbccb31f3_8 e c = .matchesText ↔ applies check_520bbccb31f3_8 e c :=
  matches_iff check_520bbccb31f3_8 e c
example : tests check_520bbccb31f3_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第二十四条（节选）　鼓励具备现场分类条件的施工单位按照分类要求结合施工或者拆除步骤对建筑废弃物进行分类。
鼓励事项
-/
def check_520bbccb31f3_24 : Rule := ⟨.encourage, "", none, "具备现场分类条件的施工单位按照分类要求结合施工或者拆除步骤对建筑废弃物进行分类"⟩
theorem rule_520bbccb31f3_24 (e : Evidence) (c : Claim) :
    review check_520bbccb31f3_24 e c = .matchesText ↔ applies check_520bbccb31f3_24 e c :=
  matches_iff check_520bbccb31f3_24 e c
example : tests check_520bbccb31f3_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第三十三条（节选）　鼓励投资兴办建筑废弃物回收利用企业。
鼓励事项
-/
def check_520bbccb31f3_33 : Rule := ⟨.encourage, "", none, "投资兴办建筑废弃物回收利用企业"⟩
theorem rule_520bbccb31f3_33 (e : Evidence) (c : Claim) :
    review check_520bbccb31f3_33 e c = .matchesText ↔ applies check_520bbccb31f3_33 e c :=
  matches_iff check_520bbccb31f3_33 e c
example : tests check_520bbccb31f3_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第六条（节选）　鼓励将生活垃圾分类投放要求纳入居民公约。
鼓励事项
-/
def check_c9757f2a337c_6 : Rule := ⟨.encourage, "", none, "将生活垃圾分类投放要求纳入居民公约"⟩
theorem rule_c9757f2a337c_6 (e : Evidence) (c : Claim) :
    review check_c9757f2a337c_6 e c = .matchesText ↔ applies check_c9757f2a337c_6 e c :=
  matches_iff check_c9757f2a337c_6 e c
example : tests check_c9757f2a337c_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第三十三条（节选）　鼓励生产经营单位采用适当方式回收相关废弃物品及包装物。
鼓励事项
-/
def check_c9757f2a337c_33 : Rule := ⟨.encourage, "", none, "生产经营单位采用适当方式回收相关废弃物品及包装物"⟩
theorem rule_c9757f2a337c_33 (e : Evidence) (c : Claim) :
    review check_c9757f2a337c_33 e c = .matchesText ↔ applies check_c9757f2a337c_33 e c :=
  matches_iff check_c9757f2a337c_33 e c
example : tests check_c9757f2a337c_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第四十四条（节选）　鼓励网络交易第三方平台推动简化包装物和减少一次性用品使用。
鼓励事项
-/
def check_c9757f2a337c_44 : Rule := ⟨.encourage, "", none, "网络交易第三方平台推动简化包装物和减少一次性用品使用"⟩
theorem rule_c9757f2a337c_44 (e : Evidence) (c : Claim) :
    review check_c9757f2a337c_44 e c = .matchesText ↔ applies check_c9757f2a337c_44 e c :=
  matches_iff check_c9757f2a337c_44 e c
example : tests check_c9757f2a337c_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第四十六条（节选）　支持减少因外卖产生的废弃包装物、食物残渣等生活垃圾。
支持事项
-/
def check_c9757f2a337c_46 : Rule := ⟨.support, "", none, "减少因外卖产生的废弃包装物、食物残渣等生活垃圾"⟩
theorem rule_c9757f2a337c_46 (e : Evidence) (c : Claim) :
    review check_c9757f2a337c_46 e c = .matchesText ↔ applies check_c9757f2a337c_46 e c :=
  matches_iff check_c9757f2a337c_46 e c
example : tests check_c9757f2a337c_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第四十四条（节选）　鼓励单位和个人建设和利用雨水收集利用设施。
鼓励事项
-/
def check_cbe905faf8ac_44 : Rule := ⟨.encourage, "", none, "单位和个人建设和利用雨水收集利用设施"⟩
theorem rule_cbe905faf8ac_44 (e : Evidence) (c : Claim) :
    review check_cbe905faf8ac_44 e c = .matchesText ↔ applies check_cbe905faf8ac_44 e c :=
  matches_iff check_cbe905faf8ac_44 e c
example : tests check_cbe905faf8ac_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第十八条（节选）　支持高等院校、科研机构等参与流域保护科学研究活动。
支持事项
-/
def check_2a2904070819_18 : Rule := ⟨.support, "", none, "高等院校、科研机构等参与流域保护科学研究活动"⟩
theorem rule_2a2904070819_18 (e : Evidence) (c : Claim) :
    review check_2a2904070819_18 e c = .matchesText ↔ applies check_2a2904070819_18 e c :=
  matches_iff check_2a2904070819_18 e c
example : tests check_2a2904070819_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第十五条（节选）　鼓励企业使用可重复使用的包装物和再生材料包装物。
鼓励事项
-/
def check_b8df6aa54308_15 : Rule := ⟨.encourage, "", none, "企业使用可重复使用的包装物和再生材料包装物"⟩
theorem rule_b8df6aa54308_15 (e : Evidence) (c : Claim) :
    review check_b8df6aa54308_15 e c = .matchesText ↔ applies check_b8df6aa54308_15 e c :=
  matches_iff check_b8df6aa54308_15 e c
example : tests check_b8df6aa54308_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第四十条（节选）　鼓励生产和使用采用工业废渣生产的新型建材产品。
鼓励事项
-/
def check_b8df6aa54308_40 : Rule := ⟨.encourage, "", none, "生产和使用采用工业废渣生产的新型建材产品"⟩
theorem rule_b8df6aa54308_40 (e : Evidence) (c : Claim) :
    review check_b8df6aa54308_40 e c = .matchesText ↔ applies check_b8df6aa54308_40 e c :=
  matches_iff check_b8df6aa54308_40 e c
example : tests check_b8df6aa54308_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第四十二条（节选）　鼓励企业综合利用余热、余压、城市垃圾、沼气等低热值燃料生产电力、热力。
鼓励事项
-/
def check_b8df6aa54308_42 : Rule := ⟨.encourage, "", none, "企业综合利用余热、余压、城市垃圾、沼气等低热值燃料生产电力、热力"⟩
theorem rule_b8df6aa54308_42 (e : Evidence) (c : Claim) :
    review check_b8df6aa54308_42 e c = .matchesText ↔ applies check_b8df6aa54308_42 e c :=
  matches_iff check_b8df6aa54308_42 e c
example : tests check_b8df6aa54308_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第三十三条（节选）　鼓励社会资本参与临沂商城国际化发展。
鼓励事项
-/
def check_83876447cc30_33 : Rule := ⟨.encourage, "", none, "社会资本参与临沂商城国际化发展"⟩
theorem rule_83876447cc30_33 (e : Evidence) (c : Claim) :
    review check_83876447cc30_33 e c = .matchesText ↔ applies check_83876447cc30_33 e c :=
  matches_iff check_83876447cc30_33 e c
example : tests check_83876447cc30_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第二十五条（节选）　鼓励企业投保知识产权保险。
鼓励事项
-/
def check_4042fff46363_25 : Rule := ⟨.encourage, "", none, "企业投保知识产权保险"⟩
theorem rule_4042fff46363_25 (e : Evidence) (c : Claim) :
    review check_4042fff46363_25 e c = .matchesText ↔ applies check_4042fff46363_25 e c :=
  matches_iff check_4042fff46363_25 e c
example : tests check_4042fff46363_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第七条（节选）　鼓励社会力量通过捐助、投资等方式参与健康乡村建设。
鼓励事项
-/
def check_a2182ab675fe_7 : Rule := ⟨.encourage, "", none, "社会力量通过捐助、投资等方式参与健康乡村建设"⟩
theorem rule_a2182ab675fe_7 (e : Evidence) (c : Claim) :
    review check_a2182ab675fe_7 e c = .matchesText ↔ applies check_a2182ab675fe_7 e c :=
  matches_iff check_a2182ab675fe_7 e c
example : tests check_a2182ab675fe_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第五十一条（节选）　鼓励卫生健康行业学会、协会组织专家开展健康科普活动。
鼓励事项
-/
def check_a2182ab675fe_51 : Rule := ⟨.encourage, "", none, "卫生健康行业学会、协会组织专家开展健康科普活动"⟩
theorem rule_a2182ab675fe_51 (e : Evidence) (c : Claim) :
    review check_a2182ab675fe_51 e c = .matchesText ↔ applies check_a2182ab675fe_51 e c :=
  matches_iff check_a2182ab675fe_51 e c
example : tests check_a2182ab675fe_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第二十六条（节选）　鼓励、支持养老服务组织为居家老年人上门提供生活起居、医疗康复、护理照料、保洁、助餐、助浴、助行等居家养老服务。
鼓励与支持事项
-/
def check_dfa819ccc36d_26 : Rule := ⟨.both, "", none, "养老服务组织为居家老年人上门提供生活起居、医疗康复、护理照料、保洁、助餐、助浴、助行等居家养老服务"⟩
theorem rule_dfa819ccc36d_26 (e : Evidence) (c : Claim) :
    review check_dfa819ccc36d_26 e c = .matchesText ↔ applies check_dfa819ccc36d_26 e c :=
  matches_iff check_dfa819ccc36d_26 e c
example : tests check_dfa819ccc36d_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第二十八条（节选）　鼓励家政、物业、物流、商贸、餐饮等企业为老年人提供形式多样的居家养老服务。
鼓励事项
-/
def check_dfa819ccc36d_28 : Rule := ⟨.encourage, "", none, "家政、物业、物流、商贸、餐饮等企业为老年人提供形式多样的居家养老服务"⟩
theorem rule_dfa819ccc36d_28 (e : Evidence) (c : Claim) :
    review check_dfa819ccc36d_28 e c = .matchesText ↔ applies check_dfa819ccc36d_28 e c :=
  matches_iff check_dfa819ccc36d_28 e c
example : tests check_dfa819ccc36d_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第五十二条（节选）　支持专业性的社会组织依法为有需要的老年人担任监护人或者提供相关服务。
支持事项
-/
def check_dfa819ccc36d_52 : Rule := ⟨.support, "", none, "专业性的社会组织依法为有需要的老年人担任监护人或者提供相关服务"⟩
theorem rule_dfa819ccc36d_52 (e : Evidence) (c : Claim) :
    review check_dfa819ccc36d_52 e c = .matchesText ↔ applies check_dfa819ccc36d_52 e c :=
  matches_iff check_dfa819ccc36d_52 e c
example : tests check_dfa819ccc36d_52 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第八条（节选）　鼓励单位和个人为环卫工人免费提供临时休息、饮用茶水、加热饭菜、遮风避雨等便利服务。
鼓励事项
-/
def check_0321c164980a_8 : Rule := ⟨.encourage, "", none, "单位和个人为环卫工人免费提供临时休息、饮用茶水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_0321c164980a_8 (e : Evidence) (c : Claim) :
    review check_0321c164980a_8 e c = .matchesText ↔ applies check_0321c164980a_8 e c :=
  matches_iff check_0321c164980a_8 e c
example : tests check_0321c164980a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第十三条（节选）　鼓励举行集体婚礼、公益婚礼、旅行婚礼等新型婚礼形式。
鼓励事项
-/
def check_5697bfb4a235_13 : Rule := ⟨.encourage, "", none, "举行集体婚礼、公益婚礼、旅行婚礼等新型婚礼形式"⟩
theorem rule_5697bfb4a235_13 (e : Evidence) (c : Claim) :
    review check_5697bfb4a235_13 e c = .matchesText ↔ applies check_5697bfb4a235_13 e c :=
  matches_iff check_5697bfb4a235_13 e c
example : tests check_5697bfb4a235_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第十条（节选）　鼓励金融机构为涉农出口企业、农产品跨境电商等提供融资、结算、汇率风险管理等金融服务。
鼓励事项
-/
def check_3fefb085defd_10 : Rule := ⟨.encourage, "", none, "金融机构为涉农出口企业、农产品跨境电商等提供融资、结算、汇率风险管理等金融服务"⟩
theorem rule_3fefb085defd_10 (e : Evidence) (c : Claim) :
    review check_3fefb085defd_10 e c = .matchesText ↔ applies check_3fefb085defd_10 e c :=
  matches_iff check_3fefb085defd_10 e c
example : tests check_3fefb085defd_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第十九条（节选）　鼓励法律服务志愿者参与农村公益法治宣传活动。
鼓励事项
-/
def check_a625f311ba97_19 : Rule := ⟨.encourage, "", none, "法律服务志愿者参与农村公益法治宣传活动"⟩
theorem rule_a625f311ba97_19 (e : Evidence) (c : Claim) :
    review check_a625f311ba97_19 e c = .matchesText ↔ applies check_a625f311ba97_19 e c :=
  matches_iff check_a625f311ba97_19 e c
example : tests check_a625f311ba97_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第八条（节选）　鼓励符合献血条件的国家工作人员、现役军人、医务人员、高等学校在校学生率先献血。
鼓励事项
-/
def check_ac1a5c626e46_8 : Rule := ⟨.encourage, "", none, "符合献血条件的国家工作人员、现役军人、医务人员、高等学校在校学生率先献血"⟩
theorem rule_ac1a5c626e46_8 (e : Evidence) (c : Claim) :
    review check_ac1a5c626e46_8 e c = .matchesText ↔ applies check_ac1a5c626e46_8 e c :=
  matches_iff check_ac1a5c626e46_8 e c
example : tests check_ac1a5c626e46_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第九条（节选）　鼓励国家机关、企事业单位、社会团体建立献血志愿服务组织。
鼓励事项
-/
def check_ac1a5c626e46_9 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、社会团体建立献血志愿服务组织"⟩
theorem rule_ac1a5c626e46_9 (e : Evidence) (c : Claim) :
    review check_ac1a5c626e46_9 e c = .matchesText ↔ applies check_ac1a5c626e46_9 e c :=
  matches_iff check_ac1a5c626e46_9 e c
example : tests check_ac1a5c626e46_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第十条（节选）　鼓励单位和个人对献血事业进行捐赠。
鼓励事项
-/
def check_ac1a5c626e46_10 : Rule := ⟨.encourage, "", none, "单位和个人对献血事业进行捐赠"⟩
theorem rule_ac1a5c626e46_10 (e : Evidence) (c : Claim) :
    review check_ac1a5c626e46_10 e c = .matchesText ↔ applies check_ac1a5c626e46_10 e c :=
  matches_iff check_ac1a5c626e46_10 e c
example : tests check_ac1a5c626e46_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第十九条（节选）　鼓励、支持已投入使用的住宅小区、公共建筑、公共停车场建设电动汽车充电设施。
鼓励与支持事项
-/
def check_a47a0798b4f2_19 : Rule := ⟨.both, "", none, "已投入使用的住宅小区、公共建筑、公共停车场建设电动汽车充电设施"⟩
theorem rule_a47a0798b4f2_19 (e : Evidence) (c : Claim) :
    review check_a47a0798b4f2_19 e c = .matchesText ↔ applies check_a47a0798b4f2_19 e c :=
  matches_iff check_a47a0798b4f2_19 e c
example : tests check_a47a0798b4f2_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第十四条（节选）　鼓励电梯加装电梯阻车系统。
鼓励事项
-/
def check_43edd8188fe4_14 : Rule := ⟨.encourage, "", none, "电梯加装电梯阻车系统"⟩
theorem rule_43edd8188fe4_14 (e : Evidence) (c : Claim) :
    review check_43edd8188fe4_14 e c = .matchesText ↔ applies check_43edd8188fe4_14 e c :=
  matches_iff check_43edd8188fe4_14 e c
example : tests check_43edd8188fe4_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第十五条（节选）　支持符合条件的既有住宅加装电梯。
支持事项
-/
def check_43edd8188fe4_15 : Rule := ⟨.support, "", some "符合条件的", "既有住宅加装电梯"⟩
theorem rule_43edd8188fe4_15 (e : Evidence) (c : Claim) :
    review check_43edd8188fe4_15 e c = .matchesText ↔ applies check_43edd8188fe4_15 e c :=
  matches_iff check_43edd8188fe4_15 e c
example : tests check_43edd8188fe4_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第三十五条（节选）　鼓励和支持社会各界开展沂蒙精神的学术研究、交流等活动。
鼓励与支持事项
-/
def check_8f262eb76525_35 : Rule := ⟨.both, "", none, "社会各界开展沂蒙精神的学术研究、交流等活动"⟩
theorem rule_8f262eb76525_35 (e : Evidence) (c : Claim) :
    review check_8f262eb76525_35 e c = .matchesText ↔ applies check_8f262eb76525_35 e c :=
  matches_iff check_8f262eb76525_35 e c
example : tests check_8f262eb76525_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第五十条（节选）　鼓励和支持金融机构为农村的产业发展提供融资、保险产品和服务。
鼓励与支持事项
-/
def check_43f16a4da418_50 : Rule := ⟨.both, "", none, "金融机构为农村的产业发展提供融资、保险产品和服务"⟩
theorem rule_43f16a4da418_50 (e : Evidence) (c : Claim) :
    review check_43f16a4da418_50 e c = .matchesText ↔ applies check_43f16a4da418_50 e c :=
  matches_iff check_43f16a4da418_50 e c
example : tests check_43f16a4da418_50 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第五十六条（节选）　鼓励村民委员会依法将美丽乡村建设工作的有关行为规范、权利义务、评价奖惩等内容纳入村规民约。
鼓励事项
-/
def check_43f16a4da418_56 : Rule := ⟨.encourage, "", none, "村民委员会依法将美丽乡村建设工作的有关行为规范、权利义务、评价奖惩等内容纳入村规民约"⟩
theorem rule_43f16a4da418_56 (e : Evidence) (c : Claim) :
    review check_43f16a4da418_56 e c = .matchesText ↔ applies check_43f16a4da418_56 e c :=
  matches_iff check_43f16a4da418_56 e c
example : tests check_43f16a4da418_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

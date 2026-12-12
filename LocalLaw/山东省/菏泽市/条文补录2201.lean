import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第三十一条（节选）　具体办法由市、县区人民政府确定。
决定审批主体
-/
def check_bc7809cddabc_31 : Rule := ⟨"具体办法", "市、县区人民政府", .decide, "确定", false, false⟩
theorem rule_bc7809cddabc_31 (e : Evidence) :
    review check_bc7809cddabc_31 e = .missing ↔ gap check_bc7809cddabc_31 e :=
  gap_iff check_bc7809cddabc_31 e
example : tests check_bc7809cddabc_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第五十一条（节选）　市人民代表大会常务委员会工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_fa0e2ee84748_51 : Rule := ⟨"市人民代表大会常务委员会工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_fa0e2ee84748_51 (e : Evidence) :
    review check_fa0e2ee84748_51 e = .missing ↔ gap check_fa0e2ee84748_51 e :=
  gap_iff check_fa0e2ee84748_51 e
example : tests check_fa0e2ee84748_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第五条（节选）　城乡规划委员会的产生、任期和议事规则由本级人民政府规定。
制定编制主体
-/
def check_9565b474d907_5 : Rule := ⟨"城乡规划委员会的产生、任期和议事规则", "本级人民政府", .prepare, "规定", false, false⟩
theorem rule_9565b474d907_5 (e : Evidence) :
    review check_9565b474d907_5 e = .missing ↔ gap check_9565b474d907_5 e :=
  gap_iff check_9565b474d907_5 e
example : tests check_9565b474d907_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第十一条（节选）　区辖镇控制性详细规划由镇人民政府组织编制，
组织实施主体
-/
def check_9565b474d907_11 : Rule := ⟨"区辖镇控制性详细规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_9565b474d907_11 (e : Evidence) :
    review check_9565b474d907_11 e = .missing ↔ gap check_9565b474d907_11 e :=
  gap_iff check_9565b474d907_11 e
example : tests check_9565b474d907_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第十二条（节选）　村庄规划由镇（乡）人民政府组织编制。
组织实施主体
-/
def check_9565b474d907_12 : Rule := ⟨"村庄规划", "镇（乡）人民政府", .organize, "组织编制", false, false⟩
theorem rule_9565b474d907_12 (e : Evidence) :
    review check_9565b474d907_12 e = .missing ↔ gap check_9565b474d907_12 e :=
  gap_iff check_9565b474d907_12 e
example : tests check_9565b474d907_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第二十三条（节选）　未实行物业管理且业主未自行管理的，由街道办事处、镇人民政府负责。
办理管理主体
-/
def check_599dd72c644a_23 : Rule := ⟨"未实行物业管理且业主未自行管理的，", "街道办事处、镇人民政府", .administer, "负责", false, false⟩
theorem rule_599dd72c644a_23 (e : Evidence) :
    review check_599dd72c644a_23 e = .missing ↔ gap check_599dd72c644a_23 e :=
  gap_iff check_599dd72c644a_23 e
example : tests check_599dd72c644a_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第十一条（节选）　实行物业管理的居民住宅区，按照物业服务合同由物业服务企业负责，
办理管理主体
-/
def check_8a8b041c14cb_11 : Rule := ⟨"实行物业管理的居民住宅区，按照物业服务合同", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_8a8b041c14cb_11 (e : Evidence) :
    review check_8a8b041c14cb_11 e = .missing ↔ gap check_8a8b041c14cb_11 e :=
  gap_iff check_8a8b041c14cb_11 e
example : tests check_8a8b041c14cb_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第四十条（节选）　城镇居民和单位产生的生活垃圾，由城市管理行政主管部门统一组织收集、运输、处置。
组织实施主体
-/
def check_8a8b041c14cb_40 : Rule := ⟨"城镇居民和单位产生的生活垃圾，", "城市管理行政主管部门", .organize, "统一组织收集、运输、处置", false, false⟩
theorem rule_8a8b041c14cb_40 (e : Evidence) :
    review check_8a8b041c14cb_40 e = .missing ↔ gap check_8a8b041c14cb_40 e :=
  gap_iff check_8a8b041c14cb_40 e
example : tests check_8a8b041c14cb_40 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第十一条（节选）　传承补助的标准和办法由市人民政府制定。
制定编制主体
-/
def check_051a3892848a_11 : Rule := ⟨"传承补助的标准和办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_051a3892848a_11 (e : Evidence) :
    review check_051a3892848a_11 e = .missing ↔ gap check_051a3892848a_11 e :=
  gap_iff check_051a3892848a_11 e
example : tests check_051a3892848a_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

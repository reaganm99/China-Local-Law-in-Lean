import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第八条（节选）　市和区、县（市）人民政府、房屋征收部门依照本条例的规定负有公开信息义务的，应当通过在本级人民政府门户网站上公布和房屋征收范围内的醒目位置张贴等方式公开相关信息，但是法律、行政法规、省的地方性法规和本条例另有规定的除外。
义务事项明示除外核对
-/
def check_054605e2efb7_8 : Rule :=
  ⟨"市和区、县（市）人民政府、房屋征收部门依照本条例的规定负有公开信息义务的，", .duty, "通过在本级人民政府门户网站上公布和房屋征收范围内的醒目位置张贴等方式公开相关信息", "法律、行政法规、省的地方性法规和本条例另有规定的"⟩
theorem rule_054605e2efb7_8 (e : Evidence) :
    (review check_054605e2efb7_8 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_054605e2efb7_8.exception = .yes) ∧
    (review check_054605e2efb7_8 e = ordinary check_054605e2efb7_8.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_054605e2efb7_8.exception = .no ∧ e.happened check_054605e2efb7_8.action = .yes) :=
  ⟨exception_iff check_054605e2efb7_8 e, main_iff check_054605e2efb7_8 e⟩
example : tests check_054605e2efb7_8 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二十九条（节选）　在城市、镇规划区内新建、扩建、改建、翻建建筑物、构筑物、道路、管线以及进行其他工程建设的，建设单位或者个人应当向市、县（市）人民政府城乡规划主管部门申请核发建设工程规划许可证，但依照本条例规定申请核发乡村建设规划许可证的建设项目除外。
义务事项明示除外核对
-/
def check_6e1d1f706004_29 : Rule :=
  ⟨"在城市、镇规划区内新建、扩建、改建、翻建建筑物、构筑物、道路、管线以及进行其他工程建设的，建设单位或者个人", .duty, "向市、县（市）人民政府城乡规划主管部门申请核发建设工程规划许可证", "依照本条例规定申请核发乡村建设规划许可证的建设项目"⟩
theorem rule_6e1d1f706004_29 (e : Evidence) :
    (review check_6e1d1f706004_29 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6e1d1f706004_29.exception = .yes) ∧
    (review check_6e1d1f706004_29 e = ordinary check_6e1d1f706004_29.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6e1d1f706004_29.exception = .no ∧ e.happened check_6e1d1f706004_29.action = .yes) :=
  ⟨exception_iff check_6e1d1f706004_29 e, main_iff check_6e1d1f706004_29 e⟩
example : tests check_6e1d1f706004_29 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第十八条（节选）　除涉及国家秘密的项目外，政府投资项目应当通过规定的在线审批监管平台在规定时限内办理审批手续。
义务事项明示除外核对
-/
def check_97a4c46834ed_18 : Rule :=
  ⟨"政府投资项目", .duty, "通过规定的在线审批监管平台在规定时限内办理审批手续", "涉及国家秘密的项目"⟩
theorem rule_97a4c46834ed_18 (e : Evidence) :
    (review check_97a4c46834ed_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_97a4c46834ed_18.exception = .yes) ∧
    (review check_97a4c46834ed_18 e = ordinary check_97a4c46834ed_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_97a4c46834ed_18.exception = .no ∧ e.happened check_97a4c46834ed_18.action = .yes) :=
  ⟨exception_iff check_97a4c46834ed_18 e, main_iff check_97a4c46834ed_18 e⟩
example : tests check_97a4c46834ed_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第八条（节选）　业主委员会、物业管理委员会、物业服务人、建设单位以及街道办事处、乡镇人民政府和居民委员会，依照本条例的规定负有向业主公开信息义务的，应当以书面通知、在物业管理区域主要出入口等显著位置公布或者按照管理规约、业主大会议事规则约定的其他方式公开信息，但是本条例另有规定的除外。
义务事项明示除外核对
-/
def check_2b7f3803d975_8 : Rule :=
  ⟨"业主委员会、物业管理委员会、物业服务人、建设单位以及街道办事处、乡镇人民政府和居民委员会，依照本条例的规定负有向业主公开信息义务的，", .duty, "以书面通知、在物业管理区域主要出入口等显著位置公布或者按照管理规约、业主大会议事规则约定的其他方式公开信息", "本条例另有规定的"⟩
theorem rule_2b7f3803d975_8 (e : Evidence) :
    (review check_2b7f3803d975_8 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2b7f3803d975_8.exception = .yes) ∧
    (review check_2b7f3803d975_8 e = ordinary check_2b7f3803d975_8.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2b7f3803d975_8.exception = .no ∧ e.happened check_2b7f3803d975_8.action = .yes) :=
  ⟨exception_iff check_2b7f3803d975_8 e, main_iff check_2b7f3803d975_8 e⟩
example : tests check_2b7f3803d975_8 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第二十四条（节选）　除生态保护以及按照规定开展的农耕渔事等生态体验活动外，禁止在湿地公园内以垂钓、网捞等方式捕捉鱼、虾等水生动物。
禁止事项明示除外核对
-/
def check_4a4ad3f009f2_24 : Rule :=
  ⟨"", .ban, "在湿地公园内以垂钓、网捞等方式捕捉鱼、虾等水生动物", "生态保护以及按照规定开展的农耕渔事等生态体验活动"⟩
theorem rule_4a4ad3f009f2_24 (e : Evidence) :
    (review check_4a4ad3f009f2_24 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4a4ad3f009f2_24.exception = .yes) ∧
    (review check_4a4ad3f009f2_24 e = ordinary check_4a4ad3f009f2_24.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4a4ad3f009f2_24.exception = .no ∧ e.happened check_4a4ad3f009f2_24.action = .yes) :=
  ⟨exception_iff check_4a4ad3f009f2_24 e, main_iff check_4a4ad3f009f2_24 e⟩
example : tests check_4a4ad3f009f2_24 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement

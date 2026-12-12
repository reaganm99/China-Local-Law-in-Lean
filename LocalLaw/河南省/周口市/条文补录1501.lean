import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第六条（节选）　鼓励单位和个人在时令、节气开展中医药宣传活动。
鼓励事项
-/
def check_672dc4b1f792_6 : Rule := ⟨.encourage, "", none, "单位和个人在时令、节气开展中医药宣传活动"⟩
theorem rule_672dc4b1f792_6 (e : Evidence) (c : Claim) :
    review check_672dc4b1f792_6 e c = .matchesText ↔ applies check_672dc4b1f792_6 e c :=
  matches_iff check_672dc4b1f792_6 e c
example : tests check_672dc4b1f792_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第十八条（节选）　鼓励中医学术流派在临床应用、学术推广、文化建设和对外交流等方面发挥作用。
鼓励事项
-/
def check_672dc4b1f792_18 : Rule := ⟨.encourage, "", none, "中医学术流派在临床应用、学术推广、文化建设和对外交流等方面发挥作用"⟩
theorem rule_672dc4b1f792_18 (e : Evidence) (c : Claim) :
    review check_672dc4b1f792_18 e c = .matchesText ↔ applies check_672dc4b1f792_18 e c :=
  matches_iff check_672dc4b1f792_18 e c
example : tests check_672dc4b1f792_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第十九条（节选）　支持青年中医药专业技术人员跟师学习。
支持事项
-/
def check_672dc4b1f792_19 : Rule := ⟨.support, "", none, "青年中医药专业技术人员跟师学习"⟩
theorem rule_672dc4b1f792_19 (e : Evidence) (c : Claim) :
    review check_672dc4b1f792_19 e c = .matchesText ↔ applies check_672dc4b1f792_19 e c :=
  matches_iff check_672dc4b1f792_19 e c
example : tests check_672dc4b1f792_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第三十条（节选）　鼓励设立政府引导、社会资本参与、市场化运作的中医药发展基金。
鼓励事项
-/
def check_672dc4b1f792_30 : Rule := ⟨.encourage, "", none, "设立政府引导、社会资本参与、市场化运作的中医药发展基金"⟩
theorem rule_672dc4b1f792_30 (e : Evidence) (c : Claim) :
    review check_672dc4b1f792_30 e c = .matchesText ↔ applies check_672dc4b1f792_30 e c :=
  matches_iff check_672dc4b1f792_30 e c
example : tests check_672dc4b1f792_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第三十四条（节选）　鼓励支持沿街单位的厕所在工作日上班时间内对外开放。
鼓励与支持事项
-/
def check_36b59f62c8a6_34 : Rule := ⟨.both, "", none, "沿街单位的厕所在工作日上班时间内对外开放"⟩
theorem rule_36b59f62c8a6_34 (e : Evidence) (c : Claim) :
    review check_36b59f62c8a6_34 e c = .matchesText ↔ applies check_36b59f62c8a6_34 e c :=
  matches_iff check_36b59f62c8a6_34 e c
example : tests check_36b59f62c8a6_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第九条（节选）　鼓励社会资本投资建设养老社区、机构加社区加居家三位一体的养老服务综合体、养老公寓等业态多样的养老服务设施。
鼓励事项
-/
def check_c46b76b7736f_9 : Rule := ⟨.encourage, "", none, "社会资本投资建设养老社区、机构加社区加居家三位一体的养老服务综合体、养老公寓等业态多样的养老服务设施"⟩
theorem rule_c46b76b7736f_9 (e : Evidence) (c : Claim) :
    review check_c46b76b7736f_9 e c = .matchesText ↔ applies check_c46b76b7736f_9 e c :=
  matches_iff check_c46b76b7736f_9 e c
example : tests check_c46b76b7736f_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第十条（节选）　支持有条件的农村集体经济组织、村民委员会依法依规使用集体资产为本组织成员建设公益性养老服务设施。
支持事项
-/
def check_c46b76b7736f_10 : Rule := ⟨.support, "", some "有条件的", "农村集体经济组织、村民委员会依法依规使用集体资产为本组织成员建设公益性养老服务设施"⟩
theorem rule_c46b76b7736f_10 (e : Evidence) (c : Claim) :
    review check_c46b76b7736f_10 e c = .matchesText ↔ applies check_c46b76b7736f_10 e c :=
  matches_iff check_c46b76b7736f_10 e c
example : tests check_c46b76b7736f_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第十一条（节选）　支持符合条件的、老年人比较集中的多层住宅优先加装电梯。
支持事项
-/
def check_c46b76b7736f_11 : Rule := ⟨.support, "", some "符合条件的", "、老年人比较集中的多层住宅优先加装电梯"⟩
theorem rule_c46b76b7736f_11 (e : Evidence) (c : Claim) :
    review check_c46b76b7736f_11 e c = .matchesText ↔ applies check_c46b76b7736f_11 e c :=
  matches_iff check_c46b76b7736f_11 e c
example : tests check_c46b76b7736f_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第五条（节选）　鼓励优先利用再生水、雨水等非常规水源。
鼓励事项
-/
def check_15da487a9699_5 : Rule := ⟨.encourage, "", none, "优先利用再生水、雨水等非常规水源"⟩
theorem rule_15da487a9699_5 (e : Evidence) (c : Claim) :
    review check_15da487a9699_5 e c = .matchesText ↔ applies check_15da487a9699_5 e c :=
  matches_iff check_15da487a9699_5 e c
example : tests check_15da487a9699_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第十二条（节选）　鼓励再生水输配管网和利用设施建设。
鼓励事项
-/
def check_15da487a9699_12 : Rule := ⟨.encourage, "", none, "再生水输配管网和利用设施建设"⟩
theorem rule_15da487a9699_12 (e : Evidence) (c : Claim) :
    review check_15da487a9699_12 e c = .matchesText ↔ applies check_15da487a9699_12 e c :=
  matches_iff check_15da487a9699_12 e c
example : tests check_15da487a9699_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织参与贾鲁河保护和生态修复、资源开发和节约利用、促进高质量发展的活动。
鼓励与支持事项
-/
def check_d6b620e80e3c_7 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与贾鲁河保护和生态修复、资源开发和节约利用、促进高质量发展的活动"⟩
theorem rule_d6b620e80e3c_7 (e : Evidence) (c : Claim) :
    review check_d6b620e80e3c_7 e c = .matchesText ↔ applies check_d6b620e80e3c_7 e c :=
  matches_iff check_d6b620e80e3c_7 e c
example : tests check_d6b620e80e3c_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第四十三条（节选）　鼓励多渠道投资开发利用贾鲁河流域水资源。
鼓励事项
-/
def check_d6b620e80e3c_43 : Rule := ⟨.encourage, "", none, "多渠道投资开发利用贾鲁河流域水资源"⟩
theorem rule_d6b620e80e3c_43 (e : Evidence) (c : Claim) :
    review check_d6b620e80e3c_43 e c = .matchesText ↔ applies check_d6b620e80e3c_43 e c :=
  matches_iff check_d6b620e80e3c_43 e c
example : tests check_d6b620e80e3c_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第二十八条（节选）　鼓励和支持农村集体经济组织、新型农业经营主体、农户等建设和运营管护高标准农田。
鼓励与支持事项
-/
def check_04415d1bb956_28 : Rule := ⟨.both, "", none, "农村集体经济组织、新型农业经营主体、农户等建设和运营管护高标准农田"⟩
theorem rule_04415d1bb956_28 (e : Evidence) (c : Claim) :
    review check_04415d1bb956_28 e c = .matchesText ↔ applies check_04415d1bb956_28 e c :=
  matches_iff check_04415d1bb956_28 e c
example : tests check_04415d1bb956_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二十七条（节选）　支持适合本地气候、土壤条件和种植目的的周口良种品牌在农高区的推广应用。
支持事项
-/
def check_35dabc10bc83_27 : Rule := ⟨.support, "", none, "适合本地气候、土壤条件和种植目的的周口良种品牌在农高区的推广应用"⟩
theorem rule_35dabc10bc83_27 (e : Evidence) (c : Claim) :
    review check_35dabc10bc83_27 e c = .matchesText ↔ applies check_35dabc10bc83_27 e c :=
  matches_iff check_35dabc10bc83_27 e c
example : tests check_35dabc10bc83_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第三十二条（节选）　支持重大创新成果在农高区内落地转化并实现产业化。
支持事项
-/
def check_35dabc10bc83_32 : Rule := ⟨.support, "", none, "重大创新成果在农高区内落地转化并实现产业化"⟩
theorem rule_35dabc10bc83_32 (e : Evidence) (c : Claim) :
    review check_35dabc10bc83_32 e c = .matchesText ↔ applies check_35dabc10bc83_32 e c :=
  matches_iff check_35dabc10bc83_32 e c
example : tests check_35dabc10bc83_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第四十一条（节选）　鼓励企业与农民专业合作社、农户等建立优势互补、合理分工、互利共赢、共同发展的利益联结机制。
鼓励事项
-/
def check_35dabc10bc83_41 : Rule := ⟨.encourage, "", none, "企业与农民专业合作社、农户等建立优势互补、合理分工、互利共赢、共同发展的利益联结机制"⟩
theorem rule_35dabc10bc83_41 (e : Evidence) (c : Claim) :
    review check_35dabc10bc83_41 e c = .matchesText ↔ applies check_35dabc10bc83_41 e c :=
  matches_iff check_35dabc10bc83_41 e c
example : tests check_35dabc10bc83_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

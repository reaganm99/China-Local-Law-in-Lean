import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第三条（节选）　发展供热事业应当遵循政府主导、企业经营、统一规划、配套建设、保障安全、节能环保的原则。
并列原则核对
-/
def check_bc7809cddabc_3 : Rule := ⟨.principles, "发展供热事业", "遵循", "政府主导", ["企业经营", "统一规划", "配套建设", "保障安全", "节能环保"]⟩
theorem rule_bc7809cddabc_3 (e : Evidence) :
    review check_bc7809cddabc_3 e = .unmet ↔ gap check_bc7809cddabc_3 e :=
  gap_iff check_bc7809cddabc_3 e
example : tests check_bc7809cddabc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第二十五条（节选）　废旧物回收网点和交易市场应当符合环境保护、安全和消防等规定。
规定要求核对
-/
def check_b2a94ee0afa3_25 : Rule := ⟨.provisions, "废旧物回收网点和交易市场", "符合", "环境保护、安全和消防等规定", []⟩
theorem rule_b2a94ee0afa3_25 (e : Evidence) :
    review check_b2a94ee0afa3_25 e = .unmet ↔ gap check_b2a94ee0afa3_25 e :=
  gap_iff check_b2a94ee0afa3_25 e
example : tests check_b2a94ee0afa3_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第四条（节选）　地下管线管理应当遵循规划引领、统筹建设、信息共享、安全运行的原则。
并列原则核对
-/
def check_8097b877f607_4 : Rule := ⟨.principles, "地下管线管理", "遵循", "规划引领", ["统筹建设", "信息共享", "安全运行"]⟩
theorem rule_8097b877f607_4 (e : Evidence) :
    review check_8097b877f607_4 e = .unmet ↔ gap check_8097b877f607_4 e :=
  gap_iff check_8097b877f607_4 e
example : tests check_8097b877f607_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第三十六条（节选）　地下管线档案、信息的存储、处理、传递、使用、销毁等应当符合国家有关保密规定。
规定要求核对
-/
def check_8097b877f607_36 : Rule := ⟨.provisions, "地下管线档案、信息的存储、处理、传递、使用、销毁等", "符合", "国家有关保密规定", []⟩
theorem rule_8097b877f607_36 (e : Evidence) :
    review check_8097b877f607_36 e = .unmet ↔ gap check_8097b877f607_36 e :=
  gap_iff check_8097b877f607_36 e
example : tests check_8097b877f607_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第六条（节选）　规划区内各类建设活动应当符合经依法批准的城乡规划，
规划方案核对
-/
def check_9565b474d907_6 : Rule := ⟨.planning, "规划区内各类建设活动", "符合", "经依法批准的城乡规划", []⟩
theorem rule_9565b474d907_6 (e : Evidence) :
    review check_9565b474d907_6 e = .unmet ↔ gap check_9565b474d907_6 e :=
  gap_iff check_9565b474d907_6 e
example : tests check_9565b474d907_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第十六条（节选）　对特定区域的保护、利用和管理，应当符合有关法律、法规和特定区域规划的要求。
规划方案核对
-/
def check_9565b474d907_16 : Rule := ⟨.planning, "对特定区域的保护、利用和管理，", "符合", "有关法律、法规和特定区域规划的要求", []⟩
theorem rule_9565b474d907_16 (e : Evidence) :
    review check_9565b474d907_16 e = .unmet ↔ gap check_9565b474d907_16 e :=
  gap_iff check_9565b474d907_16 e
example : tests check_9565b474d907_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第十一条（节选）　城市建设项目的绿化用地指标，应当符合国家规定的绿地率控制标准。
标准规范核对
-/
def check_599dd72c644a_11 : Rule := ⟨.technical, "城市建设项目的绿化用地指标，", "符合", "国家规定的绿地率控制标准", []⟩
theorem rule_599dd72c644a_11 (e : Evidence) :
    review check_599dd72c644a_11 e = .unmet ↔ gap check_599dd72c644a_11 e :=
  gap_iff check_599dd72c644a_11 e
example : tests check_599dd72c644a_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第二十九条（节选）　城市公共绿地内的商业、服务摊点，应当遵守公共绿地和市场监督管理部门的规定，
规定要求核对
-/
def check_599dd72c644a_29 : Rule := ⟨.provisions, "城市公共绿地内的商业、服务摊点，", "遵守", "公共绿地和市场监督管理部门的规定", []⟩
theorem rule_599dd72c644a_29 (e : Evidence) :
    review check_599dd72c644a_29 e = .unmet ↔ gap check_599dd72c644a_29 e :=
  gap_iff check_599dd72c644a_29 e
example : tests check_599dd72c644a_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第十七条（节选）　牡丹产品的加工应当符合法律法规和相关技术标准的规定。
规定要求核对
-/
def check_9b63ffe859fa_17 : Rule := ⟨.provisions, "牡丹产品的加工", "符合", "法律法规和相关技术标准的规定", []⟩
theorem rule_9b63ffe859fa_17 (e : Evidence) :
    review check_9b63ffe859fa_17 e = .unmet ↔ gap check_9b63ffe859fa_17 e :=
  gap_iff check_9b63ffe859fa_17 e
example : tests check_9b63ffe859fa_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

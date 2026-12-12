import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第七条（节选）　鼓励、支持城市供水和节约用水科学技术研究，示范推广应用新技术、新工艺、新设备、新材料，提高城市供水和节约用水的智能化、信息化和现代化水平。
政策表述与事项
-/
def check_f00cbfab531b_7 : Rule := ⟨"", [.encourage, .support], .none, "城市供水和节约用水科学技术研究，示范推广应用新技术、新工艺、新设备、新材料，提高城市供水和节约用水的智能化、信息化和现代化水平"⟩
theorem rule_f00cbfab531b_7 (e : Evidence) (cs : List Claim) :
    review check_f00cbfab531b_7 e cs = .matchesText ↔ applies check_f00cbfab531b_7 e cs :=
  matches_iff check_f00cbfab531b_7 e cs
example : tests check_f00cbfab531b_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第二十一条（节选）　鼓励城市供水单位采用智能化管理和大数据分析等措施，及时监控供水设施、水质、水量、水压等动态运行信息，强化信息应用服务。
政策表述与事项
-/
def check_f00cbfab531b_21 : Rule := ⟨"", [.encourage], .none, "城市供水单位采用智能化管理和大数据分析等措施，及时监控供水设施、水质、水量、水压等动态运行信息，强化信息应用服务"⟩
theorem rule_f00cbfab531b_21 (e : Evidence) (cs : List Claim) :
    review check_f00cbfab531b_21 e cs = .matchesText ↔ applies check_f00cbfab531b_21 e cs :=
  matches_iff check_f00cbfab531b_21 e cs
example : tests check_f00cbfab531b_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第三十条（节选）　鼓励支持单位和个人利用自有场所、设施设立爱心服务点、公益阅读点，为环卫工人等户外劳动者和其他需要帮助的人员提供饮用水、餐食加热、遮风避雨、看书读报等便利服务。
政策表述与事项
-/
def check_4a9ba984cbda_30 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人利用自有场所、设施设立爱心服务点、公益阅读点，为环卫工人等户外劳动者和其他需要帮助的人员提供饮用水、餐食加热、遮风避雨、看书读报等便利服务"⟩
theorem rule_4a9ba984cbda_30 (e : Evidence) (cs : List Claim) :
    review check_4a9ba984cbda_30 e cs = .matchesText ↔ applies check_4a9ba984cbda_30 e cs :=
  matches_iff check_4a9ba984cbda_30 e cs
example : tests check_4a9ba984cbda_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第二十八条（节选）　鼓励智能网联汽车相关社会团体、企业等联合设立社会风险基金，对因智能网联汽车遭受人身、财产损失的受害者不能得到赔偿时先予补偿。
政策表述与事项
-/
def check_682d85304e29_28 : Rule := ⟨"", [.encourage], .none, "智能网联汽车相关社会团体、企业等联合设立社会风险基金，对因智能网联汽车遭受人身、财产损失的受害者不能得到赔偿时先予补偿"⟩
theorem rule_682d85304e29_28 (e : Evidence) (cs : List Claim) :
    review check_682d85304e29_28 e cs = .matchesText ↔ applies check_682d85304e29_28 e cs :=
  matches_iff check_682d85304e29_28 e cs
example : tests check_682d85304e29_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第十四条（节选）　鼓励电动自行车及其蓄电池的生产者、销售者、维修者提供废旧蓄电池更换、回收服务，建立更换、回收台账。
政策表述与事项
-/
def check_6d4f4192b9b5_14 : Rule := ⟨"", [.encourage], .none, "电动自行车及其蓄电池的生产者、销售者、维修者提供废旧蓄电池更换、回收服务，建立更换、回收台账"⟩
theorem rule_6d4f4192b9b5_14 (e : Evidence) (cs : List Claim) :
    review check_6d4f4192b9b5_14 e cs = .matchesText ↔ applies check_6d4f4192b9b5_14 e cs :=
  matches_iff check_6d4f4192b9b5_14 e cs
example : tests check_6d4f4192b9b5_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第八条（节选）　鼓励电梯生产、使用、维护保养等单位和检验、检测机构采用信息化管理手段，并将信息上传至电梯安全综合监管平台。
政策表述与事项
-/
def check_5b0652b90ba5_8 : Rule := ⟨"", [.encourage], .none, "电梯生产、使用、维护保养等单位和检验、检测机构采用信息化管理手段，并将信息上传至电梯安全综合监管平台"⟩
theorem rule_5b0652b90ba5_8 (e : Evidence) (cs : List Claim) :
    review check_5b0652b90ba5_8 e cs = .matchesText ↔ applies check_5b0652b90ba5_8 e cs :=
  matches_iff check_5b0652b90ba5_8 e cs
example : tests check_5b0652b90ba5_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第十二条（节选）　鼓励电梯使用单位和维护保养单位运用远程监测装置，对电梯运行情况实施远程监测。
政策表述与事项
-/
def check_5b0652b90ba5_12 : Rule := ⟨"", [.encourage], .none, "电梯使用单位和维护保养单位运用远程监测装置，对电梯运行情况实施远程监测"⟩
theorem rule_5b0652b90ba5_12 (e : Evidence) (cs : List Claim) :
    review check_5b0652b90ba5_12 e cs = .matchesText ↔ applies check_5b0652b90ba5_12 e cs :=
  matches_iff check_5b0652b90ba5_12 e cs
example : tests check_5b0652b90ba5_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第二十三条（节选）　鼓励红色文化资源管理单位在重大历史事件、重要历史人物纪念日和法定纪念日期间，组织开展具有教育意义的纪念庆典仪式。
政策表述与事项
-/
def check_c71f2b232db9_23 : Rule := ⟨"", [.encourage], .none, "红色文化资源管理单位在重大历史事件、重要历史人物纪念日和法定纪念日期间，组织开展具有教育意义的纪念庆典仪式"⟩
theorem rule_c71f2b232db9_23 (e : Evidence) (cs : List Claim) :
    review check_c71f2b232db9_23 e cs = .matchesText ↔ applies check_c71f2b232db9_23 e cs :=
  matches_iff check_c71f2b232db9_23 e cs
example : tests check_c71f2b232db9_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第四条（节选）　倡导公众优先选择公共交通、新能源汽车、公共自行车等绿色方式出行。
政策表述与事项
-/
def check_aaa2613985c0_4 : Rule := ⟨"", [.advocate], .none, "公众优先选择公共交通、新能源汽车、公共自行车等绿色方式出行"⟩
theorem rule_aaa2613985c0_4 (e : Evidence) (cs : List Claim) :
    review check_aaa2613985c0_4 e cs = .matchesText ↔ applies check_aaa2613985c0_4 e cs :=
  matches_iff check_aaa2613985c0_4 e cs
example : tests check_aaa2613985c0_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第十八条（节选）　鼓励有条件的文化生态保护区、非物质文化遗产传承基地、代表性项目保护单位、代表性传承人开发具有非物质文化遗产特色的文化产品和服务，发展非物质文化遗产乡村旅游，加强具有本市特色的非物质文化遗产品牌建设。
政策表述与资格
-/
def check_3fc70492ab2d_18 : Rule := ⟨"", [.encourage], .qualification "有条件的", "文化生态保护区、非物质文化遗产传承基地、代表性项目保护单位、代表性传承人开发具有非物质文化遗产特色的文化产品和服务，发展非物质文化遗产乡村旅游，加强具有本市特色的非物质文化遗产品牌建设"⟩
theorem rule_3fc70492ab2d_18 (e : Evidence) (cs : List Claim) :
    review check_3fc70492ab2d_18 e cs = .matchesText ↔ applies check_3fc70492ab2d_18 e cs :=
  matches_iff check_3fc70492ab2d_18 e cs
example : tests check_3fc70492ab2d_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

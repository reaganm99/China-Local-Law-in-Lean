import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第四十二条（节选）　鼓励原住居民依据保护规划要求在原址居住，以房屋、资金入股等多种形式参与保护利用和开发建设，享有合理收益。
政策表述与事项
-/
def check_336cf44b95eb_42 : Rule := ⟨"", [.encourage], .none, "原住居民依据保护规划要求在原址居住，以房屋、资金入股等多种形式参与保护利用和开发建设，享有合理收益"⟩
theorem rule_336cf44b95eb_42 (e : Evidence) (cs : List Claim) :
    review check_336cf44b95eb_42 e cs = .matchesText ↔ applies check_336cf44b95eb_42 e cs :=
  matches_iff check_336cf44b95eb_42 e cs
example : tests check_336cf44b95eb_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第四十三条（节选）　鼓励对自贡非物质文化遗产的特色民俗、传统技艺、戏曲、杂技、方言等加强研究与记录，形成传统文化品牌。
政策表述与事项
-/
def check_336cf44b95eb_43 : Rule := ⟨"", [.encourage], .none, "对自贡非物质文化遗产的特色民俗、传统技艺、戏曲、杂技、方言等加强研究与记录，形成传统文化品牌"⟩
theorem rule_336cf44b95eb_43 (e : Evidence) (cs : List Claim) :
    review check_336cf44b95eb_43 e cs = .matchesText ↔ applies check_336cf44b95eb_43 e cs :=
  matches_iff check_336cf44b95eb_43 e cs
example : tests check_336cf44b95eb_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第十九条（节选）　鼓励根据山体的生态特色、自然景观优势及文化资源，因地制宜发展主题文化游、深度研学游、科普游以及全民健身、休闲游憩等多元化业态功能，规划建设绿色生态体系，完善包含步行道、骑行道、休闲座椅、无障碍坡道、文化阅读空间、健康促进和精神文明宣传栏等各类公共服务设施。
政策表述与事项
-/
def check_4fb45ad8b517_19 : Rule := ⟨"", [.encourage], .none, "根据山体的生态特色、自然景观优势及文化资源，因地制宜发展主题文化游、深度研学游、科普游以及全民健身、休闲游憩等多元化业态功能，规划建设绿色生态体系，完善包含步行道、骑行道、休闲座椅、无障碍坡道、文化阅读空间、健康促进和精神文明宣传栏等各类公共服务设施"⟩
theorem rule_4fb45ad8b517_19 (e : Evidence) (cs : List Claim) :
    review check_4fb45ad8b517_19 e cs = .matchesText ↔ applies check_4fb45ad8b517_19 e cs :=
  matches_iff check_4fb45ad8b517_19 e cs
example : tests check_4fb45ad8b517_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第二十七条（节选）　鼓励、支持保护管理责任人合理、适度、可持续地利用井盐历史文化资源，发挥其公共文化服务和社会教育功能，传承弘扬优秀井盐历史文化。
政策表述与事项
-/
def check_15d61d2c412f_27 : Rule := ⟨"", [.encourage, .support], .none, "保护管理责任人合理、适度、可持续地利用井盐历史文化资源，发挥其公共文化服务和社会教育功能，传承弘扬优秀井盐历史文化"⟩
theorem rule_15d61d2c412f_27 (e : Evidence) (cs : List Claim) :
    review check_15d61d2c412f_27 e cs = .matchesText ↔ applies check_15d61d2c412f_27 e cs :=
  matches_iff check_15d61d2c412f_27 e cs
example : tests check_15d61d2c412f_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第十二条（节选）　鼓励企业与高等院校、职业技术学校、技工院校等根据产业发展需求建立人才联合培养体系，定期组织校企对接活动，共同开展职业技能培训，提升劳动者就业能力。
政策表述与事项
-/
def check_998a481e4706_12 : Rule := ⟨"", [.encourage], .none, "企业与高等院校、职业技术学校、技工院校等根据产业发展需求建立人才联合培养体系，定期组织校企对接活动，共同开展职业技能培训，提升劳动者就业能力"⟩
theorem rule_998a481e4706_12 (e : Evidence) (cs : List Claim) :
    review check_998a481e4706_12 e cs = .matchesText ↔ applies check_998a481e4706_12 e cs :=
  matches_iff check_998a481e4706_12 e cs
example : tests check_998a481e4706_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第十九条（节选）　鼓励和支持彩灯文化理论与应用技术研究，推动彩灯传统制作技艺与现代科技、材料、装备等结合，提高传承创新能力。
政策表述与事项
-/
def check_0c4a4018ba94_19 : Rule := ⟨"", [.encourage, .support], .none, "彩灯文化理论与应用技术研究，推动彩灯传统制作技艺与现代科技、材料、装备等结合，提高传承创新能力"⟩
theorem rule_0c4a4018ba94_19 (e : Evidence) (cs : List Claim) :
    review check_0c4a4018ba94_19 e cs = .matchesText ↔ applies check_0c4a4018ba94_19 e cs :=
  matches_iff check_0c4a4018ba94_19 e cs
example : tests check_0c4a4018ba94_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第二十四条（节选）　支持开发彩灯文化主题旅游线路、研学旅游产品和演艺作品，融入巴蜀文化旅游走廊建设，促进自贡地域特色文化旅游产业发展。
政策表述与事项
-/
def check_0c4a4018ba94_24 : Rule := ⟨"", [.support], .none, "开发彩灯文化主题旅游线路、研学旅游产品和演艺作品，融入巴蜀文化旅游走廊建设，促进自贡地域特色文化旅游产业发展"⟩
theorem rule_0c4a4018ba94_24 (e : Evidence) (cs : List Claim) :
    review check_0c4a4018ba94_24 e cs = .matchesText ↔ applies check_0c4a4018ba94_24 e cs :=
  matches_iff check_0c4a4018ba94_24 e cs
example : tests check_0c4a4018ba94_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第二十二条（节选）　鼓励运用人工智能、大数据、虚拟技术等现代科技手段，实施恐龙地质遗迹资源数字化保护、展示和传播，推进恐龙地质遗迹资源转化利用。
政策表述与事项
-/
def check_270f8c71081a_22 : Rule := ⟨"", [.encourage], .none, "运用人工智能、大数据、虚拟技术等现代科技手段，实施恐龙地质遗迹资源数字化保护、展示和传播，推进恐龙地质遗迹资源转化利用"⟩
theorem rule_270f8c71081a_22 (e : Evidence) (cs : List Claim) :
    review check_270f8c71081a_22 e cs = .matchesText ↔ applies check_270f8c71081a_22 e cs :=
  matches_iff check_270f8c71081a_22 e cs
example : tests check_270f8c71081a_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第二十四条（节选）　支持利用恐龙地质遗迹资源推进地质公园建设，依法有序开展自然体验、科普教育、观光游览等活动，因地制宜促进恐龙特色旅游产业发展。
政策表述与事项
-/
def check_270f8c71081a_24 : Rule := ⟨"", [.support], .none, "利用恐龙地质遗迹资源推进地质公园建设，依法有序开展自然体验、科普教育、观光游览等活动，因地制宜促进恐龙特色旅游产业发展"⟩
theorem rule_270f8c71081a_24 (e : Evidence) (cs : List Claim) :
    review check_270f8c71081a_24 e cs = .matchesText ↔ applies check_270f8c71081a_24 e cs :=
  matches_iff check_270f8c71081a_24 e cs
example : tests check_270f8c71081a_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

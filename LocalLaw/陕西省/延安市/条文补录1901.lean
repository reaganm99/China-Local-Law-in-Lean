import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第六条（节选）　鼓励研究、开发、应用和推广农村供水用水的新技术、新工艺、新设备、新材料，提高农村供水工程建设质量和管护水平。
政策表述与事项
-/
def check_0f646405c291_6 : Rule := ⟨"", [.encourage], .none, "研究、开发、应用和推广农村供水用水的新技术、新工艺、新设备、新材料，提高农村供水工程建设质量和管护水平"⟩
theorem rule_0f646405c291_6 (e : Evidence) (cs : List Claim) :
    review check_0f646405c291_6 e cs = .matchesText ↔ applies check_0f646405c291_6 e cs :=
  matches_iff check_0f646405c291_6 e cs
example : tests check_0f646405c291_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第七条（节选）　鼓励举办者与承办者之间签订食品安全协议，明确、细化各自的食品安全责任。
政策表述与事项
-/
def check_0cfe4cb3aca7_7 : Rule := ⟨"", [.encourage], .none, "举办者与承办者之间签订食品安全协议，明确、细化各自的食品安全责任"⟩
theorem rule_0cfe4cb3aca7_7 (e : Evidence) (cs : List Claim) :
    review check_0cfe4cb3aca7_7 e cs = .matchesText ↔ applies check_0cfe4cb3aca7_7 e cs :=
  matches_iff check_0cfe4cb3aca7_7 e cs
example : tests check_0cfe4cb3aca7_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第十条（节选）　鼓励、支持、引导社会资本参与市容市貌设施的建设和经营，推进市容市貌服务市场化和社会化。
政策表述与事项
-/
def check_acb4bdf41d93_10 : Rule := ⟨"", [.encourage, .support, .guide], .none, "社会资本参与市容市貌设施的建设和经营，推进市容市貌服务市场化和社会化"⟩
theorem rule_acb4bdf41d93_10 (e : Evidence) (cs : List Claim) :
    review check_acb4bdf41d93_10 e cs = .matchesText ↔ applies check_acb4bdf41d93_10 e cs :=
  matches_iff check_acb4bdf41d93_10 e cs
example : tests check_acb4bdf41d93_10 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第二十三条（节选）　鼓励煤矸石、煤泥、粉煤灰、炉渣等资源性利用，减少大气污染物排放。
政策表述与事项
-/
def check_9baf11b4df71_23 : Rule := ⟨"", [.encourage], .none, "煤矸石、煤泥、粉煤灰、炉渣等资源性利用，减少大气污染物排放"⟩
theorem rule_9baf11b4df71_23 (e : Evidence) (cs : List Claim) :
    review check_9baf11b4df71_23 e cs = .matchesText ↔ applies check_9baf11b4df71_23 e cs :=
  matches_iff check_9baf11b4df71_23 e cs
example : tests check_9baf11b4df71_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第十四条（节选）　鼓励和支持安塞腰鼓代表性项目保护单位和代表性传承人通过注册商标、申请专利、著作权登记等形式，保护其合法权益。
政策表述与事项
-/
def check_dc808ef86621_14 : Rule := ⟨"", [.encourage, .support], .none, "安塞腰鼓代表性项目保护单位和代表性传承人通过注册商标、申请专利、著作权登记等形式，保护其合法权益"⟩
theorem rule_dc808ef86621_14 (e : Evidence) (cs : List Claim) :
    review check_dc808ef86621_14 e cs = .matchesText ↔ applies check_dc808ef86621_14 e cs :=
  matches_iff check_dc808ef86621_14 e cs
example : tests check_dc808ef86621_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三十八条（节选）　鼓励行业协会参与城乡文明建设，促进行业成员与政府及行业主管部门的合作。
政策表述与事项
-/
def check_ba56def81081_38 : Rule := ⟨"", [.encourage], .none, "行业协会参与城乡文明建设，促进行业成员与政府及行业主管部门的合作"⟩
theorem rule_ba56def81081_38 (e : Evidence) (cs : List Claim) :
    review check_ba56def81081_38 e cs = .matchesText ↔ applies check_ba56def81081_38 e cs :=
  matches_iff check_ba56def81081_38 e cs
example : tests check_ba56def81081_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第八条（节选）　鼓励和支持苹果生产经营者通过租赁、承包、股份合作等土地流转方式，集约利用土地，推进规模化种植。
政策表述与事项
-/
def check_3cef652fa6bf_8 : Rule := ⟨"", [.encourage, .support], .none, "苹果生产经营者通过租赁、承包、股份合作等土地流转方式，集约利用土地，推进规模化种植"⟩
theorem rule_3cef652fa6bf_8 (e : Evidence) (cs : List Claim) :
    review check_3cef652fa6bf_8 e cs = .matchesText ↔ applies check_3cef652fa6bf_8 e cs :=
  matches_iff check_3cef652fa6bf_8 e cs
example : tests check_3cef652fa6bf_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第二十六条（节选）　鼓励和支持苹果生产经营者依法注册自有商标，申请绿色食品、有机产品等认证，培育特色品牌。
政策表述与事项
-/
def check_3cef652fa6bf_26 : Rule := ⟨"", [.encourage, .support], .none, "苹果生产经营者依法注册自有商标，申请绿色食品、有机产品等认证，培育特色品牌"⟩
theorem rule_3cef652fa6bf_26 (e : Evidence) (cs : List Claim) :
    review check_3cef652fa6bf_26 e cs = .matchesText ↔ applies check_3cef652fa6bf_26 e cs :=
  matches_iff check_3cef652fa6bf_26 e cs
example : tests check_3cef652fa6bf_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织通过挖掘整理、创作研究、人才培养、捐赠捐助、志愿服务、提供设施等方式，参与陕北民歌保护传承发展工作。
政策表述与事项
-/
def check_b33a8b7e0bf3_7 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过挖掘整理、创作研究、人才培养、捐赠捐助、志愿服务、提供设施等方式，参与陕北民歌保护传承发展工作"⟩
theorem rule_b33a8b7e0bf3_7 (e : Evidence) (cs : List Claim) :
    review check_b33a8b7e0bf3_7 e cs = .matchesText ↔ applies check_b33a8b7e0bf3_7 e cs :=
  matches_iff check_b33a8b7e0bf3_7 e cs
example : tests check_b33a8b7e0bf3_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第二十三条（节选）　鼓励陕北民歌表演团体、代表性传承人等与互联网平台加强合作，建设在线剧院、数字剧场，培育发展线上演播展演等传播形式，加快发展新型文化业态。
政策表述与事项
-/
def check_b33a8b7e0bf3_23 : Rule := ⟨"", [.encourage], .none, "陕北民歌表演团体、代表性传承人等与互联网平台加强合作，建设在线剧院、数字剧场，培育发展线上演播展演等传播形式，加快发展新型文化业态"⟩
theorem rule_b33a8b7e0bf3_23 (e : Evidence) (cs : List Claim) :
    review check_b33a8b7e0bf3_23 e cs = .matchesText ↔ applies check_b33a8b7e0bf3_23 e cs :=
  matches_iff check_b33a8b7e0bf3_23 e cs
example : tests check_b33a8b7e0bf3_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第二十五条（节选）　鼓励和支持高等学校、职业学校、陕北民歌表演团体、创作研究机构、从业人员，在陕北民歌的曲目创作、唱腔音乐、表演形式、舞台美术等方面开展创新实践，创作、编排、演出体现时代特征和群众喜爱的精品曲目。
政策表述与事项
-/
def check_b33a8b7e0bf3_25 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、职业学校、陕北民歌表演团体、创作研究机构、从业人员，在陕北民歌的曲目创作、唱腔音乐、表演形式、舞台美术等方面开展创新实践，创作、编排、演出体现时代特征和群众喜爱的精品曲目"⟩
theorem rule_b33a8b7e0bf3_25 (e : Evidence) (cs : List Claim) :
    review check_b33a8b7e0bf3_25 e cs = .matchesText ↔ applies check_b33a8b7e0bf3_25 e cs :=
  matches_iff check_b33a8b7e0bf3_25 e cs
example : tests check_b33a8b7e0bf3_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第六条（节选）　鼓励利用热电联产、工业余热、清洁能源等多种形式发展供热事业，推广先进、节能、环保的供热新技术、新工艺、新材料、新设备。
政策表述与事项
-/
def check_670cafe70ca9_6 : Rule := ⟨"", [.encourage], .none, "利用热电联产、工业余热、清洁能源等多种形式发展供热事业，推广先进、节能、环保的供热新技术、新工艺、新材料、新设备"⟩
theorem rule_670cafe70ca9_6 (e : Evidence) (cs : List Claim) :
    review check_670cafe70ca9_6 e cs = .matchesText ↔ applies check_670cafe70ca9_6 e cs :=
  matches_iff check_670cafe70ca9_6 e cs
example : tests check_670cafe70ca9_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第二十四条（节选）　鼓励本市的非物质文化遗产代表性项目传承人、保护单位跨区域设立传承场所，开展传承、传播活动。
政策表述与事项
-/
def check_1a8d9de1585a_24 : Rule := ⟨"", [.encourage], .none, "本市的非物质文化遗产代表性项目传承人、保护单位跨区域设立传承场所，开展传承、传播活动"⟩
theorem rule_1a8d9de1585a_24 (e : Evidence) (cs : List Claim) :
    review check_1a8d9de1585a_24 e cs = .matchesText ↔ applies check_1a8d9de1585a_24 e cs :=
  matches_iff check_1a8d9de1585a_24 e cs
example : tests check_1a8d9de1585a_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第二十五条（节选）　鼓励和支持村民委员会、居民委员会、民间团体和个人采取多种形式展示展演非物质文化遗产，丰富群众文化生活。
政策表述与事项
-/
def check_1a8d9de1585a_25 : Rule := ⟨"", [.encourage, .support], .none, "村民委员会、居民委员会、民间团体和个人采取多种形式展示展演非物质文化遗产，丰富群众文化生活"⟩
theorem rule_1a8d9de1585a_25 (e : Evidence) (cs : List Claim) :
    review check_1a8d9de1585a_25 e cs = .matchesText ↔ applies check_1a8d9de1585a_25 e cs :=
  matches_iff check_1a8d9de1585a_25 e cs
example : tests check_1a8d9de1585a_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第三十三条（节选）　鼓励和支持公民、法人和其他组织通过收藏、展示、传承、资助、捐赠、奖励、提供场所、理论研究、志愿服务以及设立行业协会和开发文化产品等方式，参与非物质文化遗产保护。
政策表述与事项
-/
def check_1a8d9de1585a_33 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过收藏、展示、传承、资助、捐赠、奖励、提供场所、理论研究、志愿服务以及设立行业协会和开发文化产品等方式，参与非物质文化遗产保护"⟩
theorem rule_1a8d9de1585a_33 (e : Evidence) (cs : List Claim) :
    review check_1a8d9de1585a_33 e cs = .matchesText ↔ applies check_1a8d9de1585a_33 e cs :=
  matches_iff check_1a8d9de1585a_33 e cs
example : tests check_1a8d9de1585a_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

import Std

/- 《吴忠市城乡容貌和环境卫生治理条例》
吴忠市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-10-09
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
-/

namespace LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市城乡容貌和环境卫生治理条例»

/- 原文
第三条　城乡容貌和环境卫生治理，遵循政府主导、分级负责、部门协作、公众参与、社会监督的原则。
-/

/- 城乡容貌和环境卫生治理原则。将政府主导、分级负责、部门协作、公众参与、社会监督并列建模。 -/
def governancePrinciples (leadership tiers collaboration participation oversight : Bool) : Bool :=
  leadership && tiers && collaboration && participation && oversight

theorem principles_include_social_oversight : governancePrinciples true true true true false = false := by decide

example : governancePrinciples true true true true true = true := by decide
example : governancePrinciples true false true true true = false := by decide

/- 原文
第二十七条　城市建成区内限制饲养犬只，饲养犬只实行登记制度和强制免疫制度。
携带犬只出户外应当拴束、牵领，及时清除犬只粪便。除导盲、助残、安检、刑侦及抢险救援等特殊用途外，不得携带犬只进入办公、生产、经营等公共场所或者携带犬只乘坐公共交通工具。
各级人民政府应当加强对犬只的管理，具体办法由市、县级人民政府制定。防疫管理执行国家和自治区有关规定。
-/

/- 犬只管理办法制定主体。具体管理办法由市或县级人民政府制定。 -/
def dogRulesAuthority (municipal county : Bool) : Bool :=
  municipal || county

theorem county_can_make_dog_management_rules : dogRulesAuthority false true = true := by decide

example : dogRulesAuthority true false = true := by decide
example : dogRulesAuthority false false = false := by decide

/- 原文
第二十八条　在公共场所举办会展、推介、演出、体育赛事及公益宣传等活动的，由主办方负责维护活动场所环境卫生，清理现场遗撒物及临时悬挂、张贴条幅等宣传品。
-/

/- 公共场所活动卫生责任。公共场所活动由主办方维护卫生、清理遗撒物及临时宣传品。 -/
def eventCleanupCompliant (publicEvent maintained spillCleared materialCleared : Bool) : Bool :=
  !publicEvent || (maintained && spillCleared && materialCleared)

theorem temporary_publicity_material_must_be_removed : eventCleanupCompliant true true true false = false := by decide

example : eventCleanupCompliant true true true true = true := by decide
example : eventCleanupCompliant true false true true = false := by decide

/- 原文
第四十七条　下列区域城乡容貌和环境卫生治理责任，按以下原则确定：
（一）市、县级人民政府已确定治理区域和治理责任的，由确定的单位、组织或者个人负责；未确定治理区域和治理责任的，由所在地乡镇人民政府、街道办事处负责；
（二）居住区、街巷实行物业管理的，由物业管理单位负责；未实行物业管理的，由所在地乡镇人民政府、街道办事处负责；
（三）城乡结合部或者其他区域对治理责任有争议的，由争议区域所在地的县级人民政府确定。
-/

/- 居住区及街巷治理责任。居住区或街巷实行物业管理时，由物业管理单位负责。 -/
def propertyManagerResponsible (residentialOrLane propertyManaged : Bool) : Bool :=
  residentialOrLane && propertyManaged

theorem unmanaged_area_not_assigned_to_property_manager : propertyManagerResponsible true false = false := by decide

example : propertyManagerResponsible true true = true := by decide
example : propertyManagerResponsible false true = false := by decide

end LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市城乡容貌和环境卫生治理条例»

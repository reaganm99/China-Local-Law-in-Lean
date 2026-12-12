import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第十九条（节选）　东庄水库库区周边管理范围内禁止从事以下活动：（一）新建、扩建化工园区和化工项目；（二）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；（三）采石、采矿、挖砂等影响生态环境的活动；（四）向水体或者河道倾倒工业废渣、城镇垃圾和其他废弃物，或者在渠道、最高水位线以下的滩地和岸坡堆放、存贮固体废弃物或者其他污染物。
清单禁止适用
-/
def check_02bd70752234_19 : Rule := ⟨.prohibition, "东庄水库库区周边管理范围内禁止从事以下活动：", ["新建、扩建化工园区和化工项目", "新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目", "采石、采矿、挖砂等影响生态环境的活动", "向水体或者河道倾倒工业废渣、城镇垃圾和其他废弃物，或者在渠道、最高水位线以下的滩地和岸坡堆放、存贮固体废弃物或者其他污染物"]⟩
theorem rule_02bd70752234_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_02bd70752234_19.items[k]? = some s) (a : eligible e s) :
    review check_02bd70752234_19 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_02bd70752234_19 e k s h a
example : tests check_02bd70752234_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第五十五条（节选）　法规草案的说明应当包括以下内容：（一）法规制定、修改、废止的必要性、可行性；（二）立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况；（三）法规案起草或者形成过程；（四）法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况；（五）其他需要说明的情况。
清单义务适用
-/
def check_6cb0dcf265d9_55 : Rule := ⟨.duty, "法规草案的说明应当包括以下内容：", ["法规制定、修改、废止的必要性、可行性", "立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况", "法规案起草或者形成过程", "法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况", "其他需要说明的情况"]⟩
theorem rule_6cb0dcf265d9_55 (e : Evidence) (k : Nat) (s : String)
    (h : check_6cb0dcf265d9_55.items[k]? = some s) (a : eligible e s) :
    review check_6cb0dcf265d9_55 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6cb0dcf265d9_55 e k s h a
example : tests check_6cb0dcf265d9_55 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第六条（节选）　居民委员会应当依法做好以下养犬管理工作：（一）在本居住区内开展依法文明科学养犬的宣传教育；（二）组织本居住区居民就养犬事项依法制定公约，并监督实施；（三）接受居民对违法养犬的举报、投诉，并向有关行政管理部门报告；（四）调解因养犬引起的纠纷；（五）协助有关行政管理部门开展养犬管理工作。
清单义务适用
-/
def check_8c3326efec32_6 : Rule := ⟨.duty, "居民委员会应当依法做好以下养犬管理工作：", ["在本居住区内开展依法文明科学养犬的宣传教育", "组织本居住区居民就养犬事项依法制定公约，并监督实施", "接受居民对违法养犬的举报、投诉，并向有关行政管理部门报告", "调解因养犬引起的纠纷", "协助有关行政管理部门开展养犬管理工作"]⟩
theorem rule_8c3326efec32_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_8c3326efec32_6.items[k]? = some s) (a : eligible e s) :
    review check_8c3326efec32_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8c3326efec32_6 e k s h a
example : tests check_8c3326efec32_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第十六条（节选）　单位因工作需要养犬，应当具备下列条件：（一）配备犬笼、犬舍、围墙等圈养设施以及养犬标识；（二）有看管犬只的专门人员；（三）养犬场所在办公楼、居民小区以外；（四）有健全的养犬安全管理制度；（五）能够独立承担法律责任。
清单义务适用
-/
def check_8c3326efec32_16 : Rule := ⟨.duty, "单位因工作需要养犬，应当具备下列条件：", ["配备犬笼、犬舍、围墙等圈养设施以及养犬标识", "有看管犬只的专门人员", "养犬场所在办公楼、居民小区以外", "有健全的养犬安全管理制度", "能够独立承担法律责任"]⟩
theorem rule_8c3326efec32_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_8c3326efec32_16.items[k]? = some s) (a : eligible e s) :
    review check_8c3326efec32_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8c3326efec32_16 e k s h a
example : tests check_8c3326efec32_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

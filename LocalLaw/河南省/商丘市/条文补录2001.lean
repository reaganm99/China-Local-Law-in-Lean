import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第九条（节选）　人大代表联络站应当公示下列信息：（一）编入本站的人大代表基本信息；（二）人大代表联络站工作人员的基本信息和工作职责；（三）主要工作制度、年度工作计划等；（四）人民群众意见建议受理、交办、反馈等流程；（五）其他应当公开的信息。
清单义务适用
-/
def check_b7bcab7ca50f_9 : Rule := ⟨.duty, "人大代表联络站应当公示下列信息：", ["编入本站的人大代表基本信息", "人大代表联络站工作人员的基本信息和工作职责", "主要工作制度、年度工作计划等", "人民群众意见建议受理、交办、反馈等流程", "其他应当公开的信息"]⟩
theorem rule_b7bcab7ca50f_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_b7bcab7ca50f_9.items[k]? = some s) (a : eligible e s) :
    review check_b7bcab7ca50f_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b7bcab7ca50f_9 e k s h a
example : tests check_b7bcab7ca50f_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第十一条（节选）　农田沟渠管护应当达到以下标准：（一）沟渠无垃圾、无淤积、无堵塞，过水断面完整，排灌顺畅，水质符合灌溉标准；（二）沟渠边坡、衬砌等无缺损、无松动、无坍塌；（三）桥涵、水闸、提灌站等配套设施无损坏，运行正常；（四）田沟、路沟、村沟和干渠、支渠、斗渠、农渠等沟渠互连互通，确保旱能浇、涝能排；（五）保证沟渠正常运行的其他标准。
清单义务适用
-/
def check_436f31576348_11 : Rule := ⟨.duty, "农田沟渠管护应当达到以下标准：", ["沟渠无垃圾、无淤积、无堵塞，过水断面完整，排灌顺畅，水质符合灌溉标准", "沟渠边坡、衬砌等无缺损、无松动、无坍塌", "桥涵、水闸、提灌站等配套设施无损坏，运行正常", "田沟、路沟、村沟和干渠、支渠、斗渠、农渠等沟渠互连互通，确保旱能浇、涝能排", "保证沟渠正常运行的其他标准"]⟩
theorem rule_436f31576348_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_436f31576348_11.items[k]? = some s) (a : eligible e s) :
    review check_436f31576348_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_436f31576348_11 e k s h a
example : tests check_436f31576348_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第十五条（节选）　居民住宅区的业主、物业使用人应当履行下列消防安全责任：（一）按照自然资源和规划部门批准或者不动产权属证书载明的用途使用房屋；（二）配合村（居）民委员会、物业服务企业做好消防安全工作，发现火灾隐患及时报告；（三）安全用火、用电、用气，做好自用房屋、自用设备和场地的消防安全工作，及时消除火灾隐患；（四）需要装饰装修房屋的，应当遵循消防相关技术标准和管理规定，并落实施工现场消防安全措施；（五）设置防盗网等设施时，应当根据逃生和灭火救援需要预留或者另行设置逃生窗口；（六）法律、法规规定的其他消防安全责任。
清单义务适用
-/
def check_a8c97fc4fc55_15 : Rule := ⟨.duty, "居民住宅区的业主、物业使用人应当履行下列消防安全责任：", ["按照自然资源和规划部门批准或者不动产权属证书载明的用途使用房屋", "配合村（居）民委员会、物业服务企业做好消防安全工作，发现火灾隐患及时报告", "安全用火、用电、用气，做好自用房屋、自用设备和场地的消防安全工作，及时消除火灾隐患", "需要装饰装修房屋的，应当遵循消防相关技术标准和管理规定，并落实施工现场消防安全措施", "设置防盗网等设施时，应当根据逃生和灭火救援需要预留或者另行设置逃生窗口", "法律、法规规定的其他消防安全责任"]⟩
theorem rule_a8c97fc4fc55_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_a8c97fc4fc55_15.items[k]? = some s) (a : eligible e s) :
    review check_a8c97fc4fc55_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a8c97fc4fc55_15 e k s h a
example : tests check_a8c97fc4fc55_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第二十八条（节选）　市、县（市）、区和城乡一体化示范区精神文明建设指导机构负责以下工作：（一）将文明行为促进工作纳入文明单位评审和年度目标责任考核；（二）总结推广文明行为促进工作先进经验；（三）组织创作文学艺术作品，宣传文明行为规范，传播文明行为先进事迹；（四）评选表彰文明行为促进工作先进典型；（五）依法制定对获得文明荣誉称号的单位和个人的奖励措施；（六）其他文明行为促进工作。
清单职责适用
-/
def check_441ce5c388cc_28 : Rule := ⟨.responsibility, "市、县（市）、区和城乡一体化示范区精神文明建设指导机构负责以下工作：", ["将文明行为促进工作纳入文明单位评审和年度目标责任考核", "总结推广文明行为促进工作先进经验", "组织创作文学艺术作品，宣传文明行为规范，传播文明行为先进事迹", "评选表彰文明行为促进工作先进典型", "依法制定对获得文明荣誉称号的单位和个人的奖励措施", "其他文明行为促进工作"]⟩
theorem rule_441ce5c388cc_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_441ce5c388cc_28.items[k]? = some s) (a : eligible e s) :
    review check_441ce5c388cc_28 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_441ce5c388cc_28 e k s h a
example : tests check_441ce5c388cc_28 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

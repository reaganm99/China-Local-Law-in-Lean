import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第二十八条（节选）　作业活动开始前，作业单位应当按照规定，向海事管理机构报告作业时间、作业内容等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ea86ae5dc84_28 : Rule :=
  ⟨"作业活动开始前", "作业单位", "", "按照规定，向海事管理机构报告作业时间、作业内容等信息", .duty⟩
theorem rule_3ea86ae5dc84_28 (e : Evidence) :
    review check_3ea86ae5dc84_28 e = outcome check_3ea86ae5dc84_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ea86ae5dc84_28.context = .yes ∧ e.party check_3ea86ae5dc84_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ea86ae5dc84_28.action = .yes ∧ qualification check_3ea86ae5dc84_28 e = .yes :=
  review_iff check_3ea86ae5dc84_28 e
example : tests check_3ea86ae5dc84_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第十二条（节选）　属于非强制检定范围的计量器具，应当依法定期检定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80853f44d315_12 : Rule :=
  ⟨"属于非强制检定范围的计量器具，", "本分句依上下文确定的适用主体", "依法", "定期检定", .duty⟩
theorem rule_80853f44d315_12 (e : Evidence) :
    review check_80853f44d315_12 e = outcome check_80853f44d315_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_80853f44d315_12.context = .yes ∧ e.party check_80853f44d315_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80853f44d315_12.action = .yes ∧ qualification check_80853f44d315_12 e = .yes :=
  review_iff check_80853f44d315_12 e
example : tests check_80853f44d315_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第十二条（节选）　用户交寄邮件应当符合国家规定的封装规格、书写格式，使用标准信封和符合规定的邮资凭证，正确书写收件人姓名、地址和邮政编码。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54f7ec134c97_12 : Rule :=
  ⟨"用户交寄邮件", "本分句依上下文确定的适用主体", "", "符合国家规定的封装规格、书写格式，使用标准信封和符合规定的邮资凭证，正确书写收件人姓名、地址和邮政编码", .duty⟩
theorem rule_54f7ec134c97_12 (e : Evidence) :
    review check_54f7ec134c97_12 e = outcome check_54f7ec134c97_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_54f7ec134c97_12.context = .yes ∧ e.party check_54f7ec134c97_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54f7ec134c97_12.action = .yes ∧ qualification check_54f7ec134c97_12 e = .yes :=
  review_iff check_54f7ec134c97_12 e
example : tests check_54f7ec134c97_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第十四条（节选）　新建、扩建、改建建设工程，应当达到国家和本省规定的抗震设防要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb04e487786f_14 : Rule :=
  ⟨"新建、扩建、改建建设工程，", "本分句依上下文确定的适用主体", "", "达到国家和本省规定的抗震设防要求", .duty⟩
theorem rule_eb04e487786f_14 (e : Evidence) :
    review check_eb04e487786f_14 e = outcome check_eb04e487786f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb04e487786f_14.context = .yes ∧ e.party check_eb04e487786f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb04e487786f_14.action = .yes ∧ qualification check_eb04e487786f_14 e = .yes :=
  review_iff check_eb04e487786f_14 e
example : tests check_eb04e487786f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第二十三条（节选）　从事地质钻探、隧道挖掘、地下施工、地下勘探等活动，应当采取防护措施，防止破坏和污染地下饮用水水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5843ebd5bd0_23 : Rule :=
  ⟨"从事地质钻探、隧道挖掘、地下施工、地下勘探等活动，", "本分句依上下文确定的适用主体", "", "采取防护措施，防止破坏和污染地下饮用水水源", .duty⟩
theorem rule_b5843ebd5bd0_23 (e : Evidence) :
    review check_b5843ebd5bd0_23 e = outcome check_b5843ebd5bd0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5843ebd5bd0_23.context = .yes ∧ e.party check_b5843ebd5bd0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5843ebd5bd0_23.action = .yes ∧ qualification check_b5843ebd5bd0_23 e = .yes :=
  review_iff check_b5843ebd5bd0_23 e
example : tests check_b5843ebd5bd0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第二十五条（节选）　县级以上人民政府农业、渔业、林业、环境保护等主管部门应当按照各自职责加强农业面源污染防治，指导农业生产者科学、合理施用化肥和农药；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5843ebd5bd0_25 : Rule :=
  ⟨"县级以上人民政府农业、渔业、林业、环境保护等主管部门", "县级以上人民政府农业、渔业、林业、环境保护等主管部门", "", "按照各自职责加强农业面源污染防治，指导农业生产者科学、合理施用化肥和农药", .duty⟩
theorem rule_b5843ebd5bd0_25 (e : Evidence) :
    review check_b5843ebd5bd0_25 e = outcome check_b5843ebd5bd0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5843ebd5bd0_25.context = .yes ∧ e.party check_b5843ebd5bd0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5843ebd5bd0_25.action = .yes ∧ qualification check_b5843ebd5bd0_25 e = .yes :=
  review_iff check_b5843ebd5bd0_25 e
example : tests check_b5843ebd5bd0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第二十五条（节选）　经国家授权的机构应当依照国际通行做法设置国际船舶质量、企业安全和防污染管理、船舶检验机构等评价指标，定期开展评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4a055744cc3_25 : Rule :=
  ⟨"经国家授权的机构", "经国家授权的机构", "", "依照国际通行做法设置国际船舶质量、企业安全和防污染管理、船舶检验机构等评价指标，定期开展评价", .duty⟩
theorem rule_b4a055744cc3_25 (e : Evidence) :
    review check_b4a055744cc3_25 e = outcome check_b4a055744cc3_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4a055744cc3_25.context = .yes ∧ e.party check_b4a055744cc3_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4a055744cc3_25.action = .yes ∧ qualification check_b4a055744cc3_25 e = .yes :=
  review_iff check_b4a055744cc3_25 e
example : tests check_b4a055744cc3_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第三十一条（节选）　达到国家强制报废船龄的国际船舶，经国务院交通运输主管部门同意，并经授权的船舶检验机构检验合格后，在证书有效期内可以继续从事水路运输。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4a055744cc3_31 : Rule :=
  ⟨"达到国家强制报废船龄的国际船舶，经国务院交通运输主管部门同意，并经授权的船舶检验机构检验合格后，在证书有效期内", "本分句依上下文确定的适用主体", "", "继续从事水路运输", .choice⟩
theorem rule_b4a055744cc3_31 (e : Evidence) :
    review check_b4a055744cc3_31 e = outcome check_b4a055744cc3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4a055744cc3_31.context = .yes ∧ e.party check_b4a055744cc3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4a055744cc3_31.action = .yes ∧ qualification check_b4a055744cc3_31 e = .yes :=
  review_iff check_b4a055744cc3_31 e
example : tests check_b4a055744cc3_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

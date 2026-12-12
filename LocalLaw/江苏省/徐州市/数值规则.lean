import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文
第三十六条　违反本条例规定，擅自进行砌石、挖坑、填土、硬化土地的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127c8564d0939 := inBand 100000 1000000
theorem rule_4028abcc61277793016127c8564d0939 (fen : Nat) :
    fine_4028abcc61277793016127c8564d0939 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c8564d0939 99999, fine_4028abcc61277793016127c8564d0939 100000, fine_4028abcc61277793016127c8564d0939 1000000, fine_4028abcc61277793016127c8564d0939 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文
第十一条　承办单位对不属于本单位职权范围内的代表建议、批评和意见，应当在收到代表建议、批评和意见之日起十个工作日内，向交办单位说明情况，不得延误或者自行转办。
交办单位应当重新确定代表建议、批评和意见的承办单位。
期限余量 · 「十个工作日内」
-/
def left_ff8081819ae8b564019aed7e766f3655 := remaining .workday 10
theorem rule_ff8081819ae8b564019aed7e766f3655 (used : Nat) :
    (∃ r : Int, left_ff8081819ae8b564019aed7e766f3655 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819ae8b564019aed7e766f3655 .workday 9, left_ff8081819ae8b564019aed7e766f3655 .workday 10, left_ff8081819ae8b564019aed7e766f3655 .workday 11, left_ff8081819ae8b564019aed7e766f3655 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文
第九条　执法检查工作方案经主任会议讨论通过后，市人大常委会有关工作机构应当在五个工作日内书面通知有关法律法规实施机关。有关法律法规实施机关应当按照要求做好相关准备工作。
期限余量 · 「五个工作日内」
-/
def left_4028abcc61277793016127e3a5ef22b1 := remaining .workday 5
theorem rule_4028abcc61277793016127e3a5ef22b1 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e3a5ef22b1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127e3a5ef22b1 .workday 4, left_4028abcc61277793016127e3a5ef22b1 .workday 5, left_4028abcc61277793016127e3a5ef22b1 .workday 6, left_4028abcc61277793016127e3a5ef22b1 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第四十三条　物业服务企业应当建立物业承接查验档案，档案资料属于全体业主所有，业主有权免费查询。
前期物业服务合同期限届满或者终止的，物业服务企业应当自合同期限届满或者终止之日起十日内，向业主委员会移交物业承接查验档案资料，或者在业主委员会监督下向新选聘的物业服务企业移交。物业所在地县（市）、区物业管理主管部门予以指导、协助。
期限余量 · 「自合同期限届满或者终止之日起十日内」
-/
def left_ff808181971b86bf0197c3f74a881275 := remaining .day 10
theorem rule_ff808181971b86bf0197c3f74a881275 (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf0197c3f74a881275 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181971b86bf0197c3f74a881275 .day 9, left_ff808181971b86bf0197c3f74a881275 .day 10, left_ff808181971b86bf0197c3f74a881275 .day 11, left_ff808181971b86bf0197c3f74a881275 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文
第十九条　开办经营性公共停车场的，经营管理者应当自停车场投入使用之日起十五日内向城市管理行政主管部门备案。备案时应当提供下列材料：
（一）营业执照、不动产权属证明、经营者身份证明；
（二）停车场设施清单和停车场设计方案；
（三）经营、服务、安全管理制度和突发事件应急预案；
（四）设置停车计费和信息系统的证明、管理运行方案；
（五）法律、法规规定的其他材料。
非经营性的公共停车场在投入使用之日起十五日内向城市管理行政主管部门备案。备案时应当提供停车场设施清单、停车场相关图则、停车场交通组织方案以及停车场管理制度。
备案事项发生变更时，应当自变更之日起十日内将变更事项报备。
公共停车场停业、歇业的，经营管理者应当及时向所在地城市管理行政主管部门报备，并向社会公告。
期限余量 · 「自停车场投入使用之日起十五日内」
-/
def left_2c90e5ba64fa820601658a47b1430e75 := remaining .day 15
theorem rule_2c90e5ba64fa820601658a47b1430e75 (used : Nat) :
    (∃ r : Int, left_2c90e5ba64fa820601658a47b1430e75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba64fa820601658a47b1430e75 .day 14, left_2c90e5ba64fa820601658a47b1430e75 .day 15, left_2c90e5ba64fa820601658a47b1430e75 .day 16, left_2c90e5ba64fa820601658a47b1430e75 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第二十四条　任何单位和个人均有权对非法养犬、非法经营犬只行为进行批评、劝阻，或者举报、投诉。有关部门应当在居民住宅小区公布举报、投诉电话，对举报、投诉的违法行为应当依法进行处理，并自收到举报、投诉之日起十日内将处理结果告知举报、投诉人。
期限余量 · 「自收到举报、投诉之日起十日内」
-/
def left_ff80818186548a900186580042cd67e9 := remaining .day 10
theorem rule_ff80818186548a900186580042cd67e9 (used : Nat) :
    (∃ r : Int, left_ff80818186548a900186580042cd67e9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818186548a900186580042cd67e9 .day 9, left_ff80818186548a900186580042cd67e9 .day 10, left_ff80818186548a900186580042cd67e9 .day 11, left_ff80818186548a900186580042cd67e9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文
第九条　国家和省规定备案的农业机械，应当自购置之日起三十日内到所有人住所地的农业农村部门备案。
办理农业机械备案，应当提交所有人的身份证明、农业机械来历证明和农业机械整机出厂合格证明或者进口凭证。
期限余量 · 「自购置之日起三十日内」
-/
def left_ff8080816fbc57c101703cb4fc53553b := remaining .day 30
theorem rule_ff8080816fbc57c101703cb4fc53553b (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c101703cb4fc53553b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816fbc57c101703cb4fc53553b .day 29, left_ff8080816fbc57c101703cb4fc53553b .day 30, left_ff8080816fbc57c101703cb4fc53553b .day 31, left_ff8080816fbc57c101703cb4fc53553b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文
第二十四条　违反本条例第九条第一项、第二项、第三项规定，造成公路路面损坏、污染或者影响公路畅通的，由交通运输主管部门责令停止违法行为，可以处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff808181865494e9018657fe68483d72 := inBand 50000 500000
theorem rule_ff808181865494e9018657fe68483d72 (fen : Nat) :
    fine_ff808181865494e9018657fe68483d72 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181865494e9018657fe68483d72 49999, fine_ff808181865494e9018657fe68483d72 50000, fine_ff808181865494e9018657fe68483d72 500000, fine_ff808181865494e9018657fe68483d72 500001) =
    (false, true, true, false) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第四十四条　交通运输主管部门应当建立投诉举报制度，公开投诉举报电话、通讯地址等。受理投诉举报后，应当按照规定调查处理，并在三十日内答复处理结果。
被投诉人或者被举报人应当自接到交通运输主管部门通知之日起三日内接受调查。
投诉人、举报人应当提供出租汽车车辆牌号等有关证据及联系方式，并配合处理。
出租汽车驾驶员被投诉或者被举报的，出租汽车客运经营者应当协助调查。
期限余量 · 「自接到交通运输主管部门通知之日起三日内」
-/
def left_ff8081819b697249019b731050d17709 := remaining .day 3
theorem rule_ff8081819b697249019b731050d17709 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b731050d17709 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819b697249019b731050d17709 .day 2, left_ff8081819b697249019b731050d17709 .day 3, left_ff8081819b697249019b731050d17709 .day 4, left_ff8081819b697249019b731050d17709 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文
第五十六条　市人民代表大会及其常务委员会制定的地方性法规，应当自通过之日起十五日内报请省人民代表大会常务委员会批准。
报请批准时，应当按照格式和数量要求提交报请批准地方性法规的书面报告、地方性法规文本及其说明、相关资料。
报请批准地方性法规的书面报告，应当由常务委员会主任签署。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff8081818f19d3bc018f61aee0f55cc3 := remaining .day 15
theorem rule_ff8081818f19d3bc018f61aee0f55cc3 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f61aee0f55cc3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818f19d3bc018f61aee0f55cc3 .day 14, left_ff8081818f19d3bc018f61aee0f55cc3 .day 15, left_ff8081818f19d3bc018f61aee0f55cc3 .day 16, left_ff8081818f19d3bc018f61aee0f55cc3 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文
第十四条　市、县（市、区）人民政府应当将初步确认具有保护价值、尚未列入保护名录的历史文化资源确定为预先保护对象，自确定之日起十个工作日内向预先保护对象所有权人、使用人发出预先保护通知，并按照拟推荐保护对象对应类别书面告知其相关保护要求。所在地镇人民政府、街道办事处应当开展日常巡查。
预先保护期为六个月，自发出预先保护通知书之日起开始计算。经认定列入保护名录的，保护对象主管部门应当及时告知所有权人、使用人。预先保护期届满未列入保护名录的，预先保护失效。
期限余量 · 「自确定之日起十个工作日内」
-/
def left_ff808181927f127601967bb8a3801b6a := remaining .workday 10
theorem rule_ff808181927f127601967bb8a3801b6a (used : Nat) :
    (∃ r : Int, left_ff808181927f127601967bb8a3801b6a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f127601967bb8a3801b6a .workday 9, left_ff808181927f127601967bb8a3801b6a .workday 10, left_ff808181927f127601967bb8a3801b6a .workday 11, left_ff808181927f127601967bb8a3801b6a .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文
第二十一条　违反本条例第九条第二款、第十七条规定的，由水行政主管部门责令停止施工或者取水，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081819ff54ab801a08074594d0f96 := inBand 500000 3000000
theorem rule_ff8081819ff54ab801a08074594d0f96 (fen : Nat) :
    fine_ff8081819ff54ab801a08074594d0f96 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08074594d0f96 499999, fine_ff8081819ff54ab801a08074594d0f96 500000, fine_ff8081819ff54ab801a08074594d0f96 3000000, fine_ff8081819ff54ab801a08074594d0f96 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文
第十八条　建设项目的地名标志，应当在竣工验收前设置完成；其他地名标志，应当自地名命名、更名被批准之日起六十日内设置完成。
期限余量 · 「自地名命名、更名被批准之日起六十日内」
-/
def left_ff8081819b697249019b73201daa78c1 := remaining .day 60
theorem rule_ff8081819b697249019b73201daa78c1 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b73201daa78c1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819b697249019b73201daa78c1 .day 59, left_ff8081819b697249019b73201daa78c1 .day 60, left_ff8081819b697249019b73201daa78c1 .day 61, left_ff8081819b697249019b73201daa78c1 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文
第三十六条　建设项目开工前，建设单位应当向城建档案管理机构申请查明地下供水管网情况，城建档案管理机构应当自接到申请之日起三个工作日内给予书面答复。
因建设施工可能影响供水设施安全的，建设单位应当与供水单位共同商定供水设施保护措施，所需费用由建设单位承担；建设单位在施工前，应当通知供水单位派人到现场监督、指导。
期限余量 · 「自接到申请之日起三个工作日内」
-/
def left_4028abcc61277793016127c85a3d093d := remaining .workday 3
theorem rule_4028abcc61277793016127c85a3d093d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c85a3d093d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016127c85a3d093d .workday 2, left_4028abcc61277793016127c85a3d093d .workday 3, left_4028abcc61277793016127c85a3d093d .workday 4, left_4028abcc61277793016127c85a3d093d .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文
第十六条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告时间不少于三十日。
组织编制机关应当充分吸收专家、公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
经依法批准的城乡规划，组织编制机关应当在批准后三十日内向社会公布。
期限余量 · 「三十日内」
-/
def left_ff8081819b697249019b73208ebe78d8 := remaining .day 30
theorem rule_ff8081819b697249019b73208ebe78d8 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b73208ebe78d8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697249019b73208ebe78d8 .day 29, left_ff8081819b697249019b73208ebe78d8 .day 30, left_ff8081819b697249019b73208ebe78d8 .day 31, left_ff8081819b697249019b73208ebe78d8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文
第四十九条　违反本条例第二十五条规定，实施下列行为的，由住房和城乡建设、自然资源和规划主管部门根据各自职权分别予以处罚：
（一）勘察、设计、施工、工程监理单位超越本单位资质等级承揽城市地下空间工程的，责令停止违法行为，对勘察、设计单位或者工程监理单位处合同约定的勘察费、设计费或者监理酬金一倍以上二倍以下的罚款；对施工单位处工程合同价款百分之二以上百分之四以下的罚款，可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
（二）勘察、设计、施工、工程监理单位未取得资质证书承揽城市地下空间工程的，予以取缔，依照前项规定处罚款。
（三）工程质量检测单位未取得相应资质、超出资质许可范围从事城市地下空间建设工程质量检测活动的，其检测报告无效，处五万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款。
（四）未取得测绘资质证书，从事测绘活动的，责令停止违法行为，没收测绘成果，并处测绘约定报酬一倍以上二倍以下的罚款；情节严重的，没收测绘工具。
（五）超越资质等级许可的范围从事测绘活动的，责令停止违法行为，没收测绘成果，处测绘约定报酬一倍以上二倍以下的罚款，可以责令停业整顿或者降低测绘资质等级；情节严重的，吊销测绘资质证书。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081818d736e08018dc4562b9320d8 := inBand 5000000 10000000
theorem rule_ff8081818d736e08018dc4562b9320d8 (fen : Nat) :
    fine_ff8081818d736e08018dc4562b9320d8 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818d736e08018dc4562b9320d8 4999999, fine_ff8081818d736e08018dc4562b9320d8 5000000, fine_ff8081818d736e08018dc4562b9320d8 10000000, fine_ff8081818d736e08018dc4562b9320d8 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文
第三十四条　违反本条例第六条、第二十一条、第二十九条规定的，责令限期改正；逾期未改正的，处以一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_4028abcc61277793016127cacbf30b37 := inBand 10000 100000
theorem rule_4028abcc61277793016127cacbf30b37 (fen : Nat) :
    fine_4028abcc61277793016127cacbf30b37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_4028abcc61277793016127cacbf30b37 9999, fine_4028abcc61277793016127cacbf30b37 10000, fine_4028abcc61277793016127cacbf30b37 100000, fine_4028abcc61277793016127cacbf30b37 100001) =
    (false, true, true, false) := by decide

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文
第二十条　违反本条例规定，有下列情形之一的，由城市管理主管部门责令限期改正；逾期未改正的，给予警告，可以并处二百元以上二千元以下罚款：
（一）安装于城市建筑外立面的对外排油烟口、污水道口、炉口不符合市城市建筑外立面容貌标准的；
（二）城市建筑外立面及其附着物破损、脱落，未修复、更换或者拆除的。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff808181927f127601941a8ab70e7344 := inBand 20000 200000
theorem rule_ff808181927f127601941a8ab70e7344 (fen : Nat) :
    fine_ff808181927f127601941a8ab70e7344 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff808181927f127601941a8ab70e7344 19999, fine_ff808181927f127601941a8ab70e7344 20000, fine_ff808181927f127601941a8ab70e7344 200000, fine_ff808181927f127601941a8ab70e7344 200001) =
    (false, true, true, false) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文
第三十九条　园林绿化主管部门应当建立投诉举报受理制度，自接到投诉、举报之日起十日内作出处理，并予以答复。
期限余量 · 「自接到投诉、举报之日起十日内」
-/
def left_ff8081818b6b8423018b6ef931600a92 := remaining .day 10
theorem rule_ff8081818b6b8423018b6ef931600a92 (used : Nat) :
    (∃ r : Int, left_ff8081818b6b8423018b6ef931600a92 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818b6b8423018b6ef931600a92 .day 9, left_ff8081818b6b8423018b6ef931600a92 .day 10, left_ff8081818b6b8423018b6ef931600a92 .day 11, left_ff8081818b6b8423018b6ef931600a92 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文
第十五条　违反本条例第十三条第二项规定，未经批准设置户外广告设施的，由有关审批部门责令设置者限期拆除，并依照有关法律、法规的规定予以处罚；法律、法规没有规定的，有关审批部门可以处以一万元以上五万元以下罚款。设置者逾期未拆除的，由有关审批部门依法拆除或者申请人民法院强制拆除。
违反本条例第十三条第一项、第三项、第四项、第五项规定的，由绿地主管部门责令停止侵害、恢复原状；造成损失的，应当赔偿损失，可以并处损失额三倍以上五倍以下罚款；未造成损失的，可以并处一百元以上五百元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818b6b5560018b6efa160e0ef1 := inBand 1000000 5000000
theorem rule_ff8081818b6b5560018b6efa160e0ef1 (fen : Nat) :
    fine_ff8081818b6b5560018b6efa160e0ef1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818b6b5560018b6efa160e0ef1 999999, fine_ff8081818b6b5560018b6efa160e0ef1 1000000, fine_ff8081818b6b5560018b6efa160e0ef1 5000000, fine_ff8081818b6b5560018b6efa160e0ef1 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文
第十九条　违反本条例第十五条第一项、第二项规定，在堤身、坝身种植农作物，或者利用堤坝进行集市贸易的，由县级以上水行政主管部门责令停止违法行为，限期改正或者采取其他补救措施，处一万元以上五万元以下的罚款。
违反本条例第十五条第三项至第五项规定，防汛抢险期间非防汛抢险机动车在堤坝上行驶，非堤坝管理人员操作堤坝上的泄洪闸、输水闸以及其他设施，或者毁坏护坡草皮、块石的，县级以上水行政主管部门除责令其停止违法行为、赔偿损失、采取补救措施外，可以并处警告、没收违法所得，处一万元以下的罚款，情节严重、造成重大损失的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817e9b236f017efc4b3e12741a := inBand 1000000 5000000
theorem rule_ff8081817e9b236f017efc4b3e12741a (fen : Nat) :
    fine_ff8081817e9b236f017efc4b3e12741a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817e9b236f017efc4b3e12741a 999999, fine_ff8081817e9b236f017efc4b3e12741a 1000000, fine_ff8081817e9b236f017efc4b3e12741a 5000000, fine_ff8081817e9b236f017efc4b3e12741a 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文
第十二条　举办学前教育机构应当向县（市、区）教育行政部门提出申请，教育行政部门应当自受理之日起六十日内，对符合举办条件的公办学前教育机构予以登记注册，对符合举办条件的民办学前教育机构颁发办学许可证。对不予许可的，应当书面说明理由。
民办学前教育机构取得办学许可证后，应当依照有关法律、行政法规到所在地民政部门进行登记。
学前教育机构应当在办学场所公示办学许可证和登记证书。
期限余量 · 「自受理之日起六十日内」
-/
def left_4028abcc61277793016127d419d71336 := remaining .day 60
theorem rule_4028abcc61277793016127d419d71336 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d419d71336 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127d419d71336 .day 59, left_4028abcc61277793016127d419d71336 .day 60, left_4028abcc61277793016127d419d71336 .day 61, left_4028abcc61277793016127d419d71336 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文
第四十六条　违反本条例第十八条规定，生产经营单位未按照规定对有关从业人员进行安全生产教育和培训的，责令限期改正，处一万元以上十万元以下罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f127601941a88c6e9731f := inBand 1000000 10000000
theorem rule_ff808181927f127601941a88c6e9731f (fen : Nat) :
    fine_ff808181927f127601941a88c6e9731f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f127601941a88c6e9731f 999999, fine_ff808181927f127601941a88c6e9731f 1000000, fine_ff808181927f127601941a88c6e9731f 10000000, fine_ff808181927f127601941a88c6e9731f 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文
第二十一条　违反本条例规定，有下列行为之一的，由林业主管部门按照以下规定处罚：
（一）违反第十一条第三款规定的，责令限期恢复原状，逾期不恢复原状的，由林业主管部门代为恢复，所需费用由违法者承担；
（二）违反第十六条第（一）项规定的，责令限期恢复原状，并处非法占用林地每平方米二十元以上三十元以下的罚款；
（三）违反第十六条第（二）项规定，采叶、采花、采果、采种、挖掘树根、剥树皮，致使树木、野生植物受到毁坏的，责令停止违法行为，赔偿损失，没收违法所得，责令补种毁坏树木株数一倍以上三倍以下的树木，可以并处毁坏树木、野生植物价值一倍以上五倍以下的罚款；砍伐、采挖珍贵树木或者树龄十年以上树木的，责令补植砍伐、采挖株数十倍的树木，没收砍伐、采挖的树木或者违法所得，并处树木价值三倍以上十倍以下的罚款；拒不补植树木的，由林业主管部门代为补植，所需费用由违法者承担；
（四）违反第十六条第（三）项规定，致使树木、野生植物受到毁坏的，责令停止违法行为，赔偿损失，补种毁坏树木株数一倍以上三倍以下的树木，可以处毁坏树木、野生植物价值一倍以上五倍以下的罚款；对树木、野生植物未造成毁坏或者林地上没有树木、野生植物的，责令停止违法行为，限期恢复原状，可以处非法损毁、占用的林地每平方米十元以下的罚款；
（五）违反第十六条第（四）项规定的，责令停止违法行为，给予警告，对个人并处二百元以上三千元以下的罚款，对单位并处一万元以上五万元以下的罚款；
（六）违反第十六条第（五）项规定的，责令限期清理，恢复原状；情节严重的，可以处以五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161288713c03e8c := inBand 1000000 5000000
theorem rule_4028abcc612777930161288713c03e8c (fen : Nat) :
    fine_4028abcc612777930161288713c03e8c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161288713c03e8c 999999, fine_4028abcc612777930161288713c03e8c 1000000, fine_4028abcc612777930161288713c03e8c 5000000, fine_4028abcc612777930161288713c03e8c 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文
第十五条　通过调查，工会发现用人单位有违反劳动法律、法规，损害劳动者合法权益情况的，可以发出《工会劳动法律监督整改意见书》，要求用人单位予以整改。用人单位应当在收到《工会劳动法律监督整改意见书》之日起十五个工作日内，将整改情况书面回复工会。
用人单位拒不整改的，市、县（市）、区总工会，徐州经济技术开发区总工会、徐州淮海国际港务区总工会可以向同级人民政府有关行政部门，徐州经济技术开发区、徐州淮海国际港务区有关职能部门递交《工会劳动法律监督处理建议书》。有关行政部门或者职能部门收到《工会劳动法律监督处理建议书》，符合立案条件的，应当在五个工作日内立案；认为不符合立案条件的，应当书面说明理由。
有关行政部门或者职能部门立案后，应当在法律、法规规定的时限内查处，并及时向工会反馈处理结果。
期限余量 · 「十五个工作日内」
-/
def left_ff8081817e9b2546017efc520e274d7a := remaining .workday 15
theorem rule_ff8081817e9b2546017efc520e274d7a (used : Nat) :
    (∃ r : Int, left_ff8081817e9b2546017efc520e274d7a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817e9b2546017efc520e274d7a .workday 14, left_ff8081817e9b2546017efc520e274d7a .workday 15, left_ff8081817e9b2546017efc520e274d7a .workday 16, left_ff8081817e9b2546017efc520e274d7a .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文
第三十一条　违反本条例第二十条第一款第九项规定，农贸市场经营管理者未建立健全病媒生物预防控制制度，未设置病媒生物预防控制设施，或者未落实专人负责病媒生物预防控制工作的，由卫生健康部门责令限期改正；逾期不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff8081817e9b2546017efc61d6d954c9 := inBand 300000 1000000
theorem rule_ff8081817e9b2546017efc61d6d954c9 (fen : Nat) :
    fine_ff8081817e9b2546017efc61d6d954c9 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8081817e9b2546017efc61d6d954c9 299999, fine_ff8081817e9b2546017efc61d6d954c9 300000, fine_ff8081817e9b2546017efc61d6d954c9 1000000, fine_ff8081817e9b2546017efc61d6d954c9 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第二十条　经营机动车清洗场，应当符合下列规定：
（一）有满足清洗车辆所必需的房屋或者场地；
（二）有污水、污泥收集、处理设施；
（三）法律、法规和相关技术规范规定的其他要求。
违反前款规定的，责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab801a0806fc2210f59 := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a0806fc2210f59 (fen : Nat) :
    fine_ff8081819ff54ab801a0806fc2210f59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0806fc2210f59 999999, fine_ff8081819ff54ab801a0806fc2210f59 1000000, fine_ff8081819ff54ab801a0806fc2210f59 5000000, fine_ff8081819ff54ab801a0806fc2210f59 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文
第二十七条　违反本条例第八条规定，擅自设置建筑垃圾处置设施、场所的，由环境卫生主管部门责令改正，没收违法所得，处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff541ea01a0807183a71c1b := inBand 10000000 100000000
theorem rule_ff8081819ff541ea01a0807183a71c1b (fen : Nat) :
    fine_ff8081819ff541ea01a0807183a71c1b fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0807183a71c1b 9999999, fine_ff8081819ff541ea01a0807183a71c1b 10000000, fine_ff8081819ff541ea01a0807183a71c1b 100000000, fine_ff8081819ff541ea01a0807183a71c1b 100000001) =
    (false, true, true, false) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文
第十九条　单独发包并应当申领施工许可证的建筑装饰装修工程，自建筑装饰装修合同订立之日起十五日内，装修人、施工方应当向住房和城乡建设部门登记。
期限余量 · 「自建筑装饰装修合同订立之日起十五日内」
-/
def left_ff8081819b697249019b73205ba878ce := remaining .day 15
theorem rule_ff8081819b697249019b73205ba878ce (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b73205ba878ce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819b697249019b73205ba878ce .day 14, left_ff8081819b697249019b73205ba878ce .day 15, left_ff8081819b697249019b73205ba878ce .day 16, left_ff8081819b697249019b73205ba878ce .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文
第三十一条　寄件人、收件人对快递服务质量不满意的，可以向经营快递业务的企业投诉，经营快递业务的企业应当自接到投诉之日起七日内予以处理并告知投诉人。
寄件人、收件人对快递服务质量不满意或者对经营快递业务的企业的处理有异议的，可以向邮政管理部门申诉。邮政管理部门应当自接到申诉之日起三十日内作出答复。
期限余量 · 「自接到投诉之日起七日内」
-/
def left_ff8081818a1cb546018a250a775b1541 := remaining .day 7
theorem rule_ff8081818a1cb546018a250a775b1541 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a250a775b1541 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818a1cb546018a250a775b1541 .day 6, left_ff8081818a1cb546018a250a775b1541 .day 7, left_ff8081818a1cb546018a250a775b1541 .day 8, left_ff8081818a1cb546018a250a775b1541 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第四十六条　房屋安全鉴定单位违反本条例第三十一条第二款规定，提供虚假鉴定报告的，由市房屋安全行政主管部门责令限期改正，没收违法所得，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_2c90e5b9688824190168ac1f6b4b0a34 := inBand 5000000 10000000
theorem rule_2c90e5b9688824190168ac1f6b4b0a34 (fen : Nat) :
    fine_2c90e5b9688824190168ac1f6b4b0a34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_2c90e5b9688824190168ac1f6b4b0a34 4999999, fine_2c90e5b9688824190168ac1f6b4b0a34 5000000, fine_2c90e5b9688824190168ac1f6b4b0a34 10000000, fine_2c90e5b9688824190168ac1f6b4b0a34 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第四十八条　违反本条例第二十四条规定，未采取扬尘污染防治措施的，由住房和城乡建设等主管部门责令改正；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff54ab801a0807098530f5c := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a0807098530f5c (fen : Nat) :
    fine_ff8081819ff54ab801a0807098530f5c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0807098530f5c 199999, fine_ff8081819ff54ab801a0807098530f5c 200000, fine_ff8081819ff54ab801a0807098530f5c 2000000, fine_ff8081819ff54ab801a0807098530f5c 2000001) =
    (false, true, true, false) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文
第十六条　建设项目确定后，建设单位应当向城建档案管理机构申请查明排水设施情况，城建档案管理机构应当自接到申请之日起三个工作日内给予书面答复。
期限余量 · 「自接到申请之日起三个工作日内」
-/
def left_ff8081819ff541ea01a080728cc31c3b := remaining .workday 3
theorem rule_ff8081819ff541ea01a080728cc31c3b (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a080728cc31c3b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081819ff541ea01a080728cc31c3b .workday 2, left_ff8081819ff541ea01a080728cc31c3b .workday 3, left_ff8081819ff541ea01a080728cc31c3b .workday 4, left_ff8081819ff541ea01a080728cc31c3b .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第二十八条　旅行社设立分社的，应当在分社所在地办理设立登记，并自设立登记之日起三个工作日内向分社所在地的旅游主管部门备案。旅行社分社的设立不受地域限制。分社的经营范围不得超出设立分社的旅行社的经营范围。
旅行社设立专门招徕旅游者、提供旅游咨询的服务网点应当依法办理设立登记手续，并向所在地的旅游主管部门备案。服务网点应当接受旅行社的统一管理，不得从事招徕、咨询以外的活动。
期限余量 · 「自设立登记之日起三个工作日内」
-/
def left_ff8081817e9b236f017efc5da3e27f95 := remaining .workday 3
theorem rule_ff8081817e9b236f017efc5da3e27f95 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b236f017efc5da3e27f95 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081817e9b236f017efc5da3e27f95 .workday 2, left_ff8081817e9b236f017efc5da3e27f95 .workday 3, left_ff8081817e9b236f017efc5da3e27f95 .workday 4, left_ff8081817e9b236f017efc5da3e27f95 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文
第三十二条　采供血机构、医疗机构未履行献血者信息保密义务，造成信息泄露的，由卫生健康行政部门处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081817e9b1ec8017efc5889bd7a60 := inBand 100000 1000000
theorem rule_ff8081817e9b1ec8017efc5889bd7a60 (fen : Nat) :
    fine_ff8081817e9b1ec8017efc5889bd7a60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081817e9b1ec8017efc5889bd7a60 99999, fine_ff8081817e9b1ec8017efc5889bd7a60 100000, fine_ff8081817e9b1ec8017efc5889bd7a60 1000000, fine_ff8081817e9b1ec8017efc5889bd7a60 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文
第十六条　违反本条例规定，利用景区国有建设用地和建筑物设立不对外开放的餐饮、健身、娱乐等场所的，由景区管理机构责令限期改正；逾期不改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_4028abcc61277793016127d6668f1564 := inBand 5000000 10000000
theorem rule_4028abcc61277793016127d6668f1564 (fen : Nat) :
    fine_4028abcc61277793016127d6668f1564 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127d6668f1564 4999999, fine_4028abcc61277793016127d6668f1564 5000000, fine_4028abcc61277793016127d6668f1564 10000000, fine_4028abcc61277793016127d6668f1564 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文
第二十七条　村集体经济组织应当建立财务公开制度，及时、真实地公布财务活动。年初公布财务计划，每月或者每季度公布各项收入、支出情况，年终公布各项财务活动情况。发生重大财务事项的，应当自重大财务事项发生之日起五日内向本集体经济组织成员公布。重大财务事项的标准由县（市）、区农业农村主管部门确定。
村集体经济组织成员或者监事会要求公开的专项财务活动，村集体经济组织应当单独公布，重要的财务活动应当逐项逐笔公布。实行会计委托代理的，代理机构应该按照规定及时提供相应的财务公开资料并协助村集体经济组织进行财务公开。
期限余量 · 「自重大财务事项发生之日起五日内」
-/
def left_ff8081817e9b1ec8017efc42de006b01 := remaining .day 5
theorem rule_ff8081817e9b1ec8017efc42de006b01 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b1ec8017efc42de006b01 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817e9b1ec8017efc42de006b01 .day 4, left_ff8081817e9b1ec8017efc42de006b01 .day 5, left_ff8081817e9b1ec8017efc42de006b01 .day 6, left_ff8081817e9b1ec8017efc42de006b01 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文
第二十二条　有下列行为之一的，由档案主管部门给予警告，并对单位处以一万元以上十万元以下的罚款，对个人处以五百元以上五千元以下的罚款；造成财产损失或者其他损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任：
（一）丢失属于国家所有的档案的；
（二）擅自提供、抄录、复制、公布属于国家所有的档案的；
（三）篡改、损毁、伪造档案或者擅自销毁档案的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819b697220019b731fce8104ad := inBand 1000000 10000000
theorem rule_ff8081819b697220019b731fce8104ad (fen : Nat) :
    fine_ff8081819b697220019b731fce8104ad fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819b697220019b731fce8104ad 999999, fine_ff8081819b697220019b731fce8104ad 1000000, fine_ff8081819b697220019b731fce8104ad 10000000, fine_ff8081819b697220019b731fce8104ad 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文
第五十一条　违反本条例第十九条规定，港口经营人有下列行为之一的，责令改正，处一万元以上三万元以下罚款：
（一）超过船舶、车辆载货定额配载货物；
（二）未按照码头泊位性质和功能接靠船舶或者超过码头靠泊等级接靠船舶，但接靠满足相关条件的减载船舶除外。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819ff54ab801a08073c7830f7e := inBand 1000000 3000000
theorem rule_ff8081819ff54ab801a08073c7830f7e (fen : Nat) :
    fine_ff8081819ff54ab801a08073c7830f7e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08073c7830f7e 999999, fine_ff8081819ff54ab801a08073c7830f7e 1000000, fine_ff8081819ff54ab801a08073c7830f7e 3000000, fine_ff8081819ff54ab801a08073c7830f7e 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文
第五十一条　违反本条例第四十七条第一、二项规定，在河湖内采用圈圩、网箱、围网、围栏养殖的，由水行政主管部门责令停止违法行为，限期拆除，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817b63b679017b7630d2db23d1 := inBand 1000000 5000000
theorem rule_ff8081817b63b679017b7630d2db23d1 (fen : Nat) :
    fine_ff8081817b63b679017b7630d2db23d1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817b63b679017b7630d2db23d1 999999, fine_ff8081817b63b679017b7630d2db23d1 1000000, fine_ff8081817b63b679017b7630d2db23d1 5000000, fine_ff8081817b63b679017b7630d2db23d1 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文
第十九条　有下列行为之一的，由市、县（市）水行政主管部门或者流域管理机构依据职权，按照下列规定处理：
（一）在河道禁采区或者禁采期采砂的，责令停止违法行为，暂扣违法采砂作业工具，没收违法所得，并处五万元以上十五万元以下罚款；
（二）未取得《河道采砂许可证》或者未按照《河道采砂许可证》规定在河道可采区或者可采期采砂的，责令停止违法行为，暂扣违法采砂作业工具，没收违法所得，并处一万元以上十万元以下罚款；
（三）违反本条例第十六条第一款规定，未按照公告要求停止采砂活动的，暂扣采砂作业工具，并处一万元以下罚款；
（四）违反本条例第十七条第二款规定，未及时清除弃料或者复平堆物的，责令清除、复平。拒不履行的，代为履行，费用由责任人承担，并处五万元以下罚款；
（五）出租、出借、擅自转让《河道采砂许可证》的，没收违法所得，并处一万元以下罚款。
暂扣违法采砂作业工具的，应当告知当事人在规定期限接受处理，逾期不接受处理的，依法拍卖或者销毁。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127d279a311d0 := inBand 1000000 10000000
theorem rule_4028abcc61277793016127d279a311d0 (fen : Nat) :
    fine_4028abcc61277793016127d279a311d0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127d279a311d0 999999, fine_4028abcc61277793016127d279a311d0 1000000, fine_4028abcc61277793016127d279a311d0 10000000, fine_4028abcc61277793016127d279a311d0 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第五十一条　违反本条例第二十三条规定，个体工商户未按照国家标准、行业标准配置消防设施、器材的，由消防救援机构责令改正，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818b6b80c1018b6ef77fc90a88 := inBand 50000 200000
theorem rule_ff8081818b6b80c1018b6ef77fc90a88 (fen : Nat) :
    fine_ff8081818b6b80c1018b6ef77fc90a88 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818b6b80c1018b6ef77fc90a88 49999, fine_ff8081818b6b80c1018b6ef77fc90a88 50000, fine_ff8081818b6b80c1018b6ef77fc90a88 200000, fine_ff8081818b6b80c1018b6ef77fc90a88 200001) =
    (false, true, true, false) := by decide

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文
第二十九条　有下列行为之一的，由卫生行政管理部门责令其改正、采取补救措施，并可以按照以下规定处罚：
（一）对未按照规定进行卫生健康教育的单位，给予警告、处以一百元以上五百元以下罚款；
（二）对未按照规定组织辖区内单位和个人消杀病媒生物活动的居（村）民委员会，给予警告；
（三）对未按照规定参加消杀病媒生物活动的单位，给予警告、处以一百元以上一千元以下罚款；
（四）对未按照规定做好日常防范、消杀病媒生物工作，使病媒生物密度未控制在国家规定标准之内的单位和个体经营者，给予警告、处以二百元以上一千元以下罚款；
（五）对未按照规定进行消杀病媒生物的专业除害机构，给予警告、处以除害费用二倍以下罚款；
（六）对未按照规定采取禁止吸烟措施的单位，给予警告、处以一百元以上一千元以下罚款；
（七）对在禁止吸烟的公共场所的吸烟者，处以十元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_4028abcc61277793016127cad1680b3b := inBand 10000 50000
theorem rule_4028abcc61277793016127cad1680b3b (fen : Nat) :
    fine_4028abcc61277793016127cad1680b3b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc61277793016127cad1680b3b 9999, fine_4028abcc61277793016127cad1680b3b 10000, fine_4028abcc61277793016127cad1680b3b 50000, fine_4028abcc61277793016127cad1680b3b 50001) =
    (false, true, true, false) := by decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文
第四十六条　管理责任人违反本条例第二十四条第二项规定，未按照相关规范设置生活垃圾分类收集容器、收集设施的，由环境卫生主管部门责令限期改正；逾期未改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819ff54a6401a080710edf7160 := inBand 100000 1000000
theorem rule_ff8081819ff54a6401a080710edf7160 (fen : Nat) :
    fine_ff8081819ff54a6401a080710edf7160 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a080710edf7160 99999, fine_ff8081819ff54a6401a080710edf7160 100000, fine_ff8081819ff54a6401a080710edf7160 1000000, fine_ff8081819ff54a6401a080710edf7160 1000001) =
    (false, true, true, false) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第三十一条　电梯检验机构应当自接到电梯使用单位的检验申请之日起五个工作日内安排检验。检验完毕后，应当在十个工作日内出具电梯检验报告。
期限余量 · 「自接到电梯使用单位的检验申请之日起五个工作日内」
-/
def left_ff80818186548a90018658001bb267e8 := remaining .workday 5
theorem rule_ff80818186548a90018658001bb267e8 (used : Nat) :
    (∃ r : Int, left_ff80818186548a90018658001bb267e8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818186548a90018658001bb267e8 .workday 4, left_ff80818186548a90018658001bb267e8 .workday 5, left_ff80818186548a90018658001bb267e8 .workday 6, left_ff80818186548a90018658001bb267e8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文
第十一条　计划用水户应当于每年十二月三十一日前向水行政主管部门提出下一年度用水计划申请。水行政主管部门应当于次年一月三十一日前下达。
新增的计划用水户应当在用水前三十日内向水行政主管部门提出本年度用水计划申请，水行政主管部门应当自收到申请之日起十个工作日内下达。
水行政主管部门应当将计划用水户申请用水计划提交材料的目录和示范文本等予以公示。
除停止用水及其他正当事由外，计划用水户未在规定期限内提出用水计划申请的，水行政主管部门应当告知其限期提出；逾期仍未提出的，由水行政主管部门按照规定直接下达其用水计划，并通知计划用水户。
期限余量 · 「自收到申请之日起十个工作日内」
-/
def left_ff80808176d5cbce0176d6529fce00b6 := remaining .workday 10
theorem rule_ff80808176d5cbce0176d6529fce00b6 (used : Nat) :
    (∃ r : Int, left_ff80808176d5cbce0176d6529fce00b6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80808176d5cbce0176d6529fce00b6 .workday 9, left_ff80808176d5cbce0176d6529fce00b6 .workday 10, left_ff80808176d5cbce0176d6529fce00b6 .workday 11, left_ff80808176d5cbce0176d6529fce00b6 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文
第二十四条　行政执法部门或者其他单位和个人，对政府法制工作机构处理决定不服向其提出复查申请的，政府法制工作机构应当在收到复查申请之日起十五个工作日内作出复查处理决定。原处理决定错误的，应当及时纠正。
期限余量 · 「十五个工作日内」
-/
def left_4028abcc61277793016127d4153c1332 := remaining .workday 15
theorem rule_4028abcc61277793016127d4153c1332 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d4153c1332 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127d4153c1332 .workday 14, left_4028abcc61277793016127d4153c1332 .workday 15, left_4028abcc61277793016127d4153c1332 .workday 16, left_4028abcc61277793016127d4153c1332 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第五十三条　违反本条例第三十九条第一项至第十项规定的，由轨道交通经营单位处警告或者二十元以上五十元以下罚款；违反第十一项至第十四项规定的，由轨道交通经营单位对个人处五十元以上二百元以下罚款，对单位处二百元以上一千元以下罚款；造成损失的，依法承担民事责任；违反治安管理规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_2c90e5b96c128b4c016cad10a9bb0e0e := inBand 2000 5000
theorem rule_2c90e5b96c128b4c016cad10a9bb0e0e (fen : Nat) :
    fine_2c90e5b96c128b4c016cad10a9bb0e0e fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_2c90e5b96c128b4c016cad10a9bb0e0e 1999, fine_2c90e5b96c128b4c016cad10a9bb0e0e 2000, fine_2c90e5b96c128b4c016cad10a9bb0e0e 5000, fine_2c90e5b96c128b4c016cad10a9bb0e0e 5001) =
    (false, true, true, false) := by decide

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文
第四十一条　违反本条例第十七条第一款第七项规定，在骆马湖湖区内圈圩养殖的，由水行政等部门责令停止违法行为，限期拆除并恢复原状，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab801a0807214c50f65 := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a0807214c50f65 (fen : Nat) :
    fine_ff8081819ff54ab801a0807214c50f65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0807214c50f65 999999, fine_ff8081819ff54ab801a0807214c50f65 1000000, fine_ff8081819ff54ab801a0807214c50f65 5000000, fine_ff8081819ff54ab801a0807214c50f65 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric

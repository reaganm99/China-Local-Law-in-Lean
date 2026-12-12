import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文
第三十九条　违反本条例第二十一条规定，村（居）民擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的建筑垃圾的，由县级人民政府环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54a6401a04781b00a3735 := inBand 10000 100000
theorem rule_ff8081819ff54a6401a04781b00a3735 (fen : Nat) :
    fine_ff8081819ff54a6401a04781b00a3735 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a04781b00a3735 9999, fine_ff8081819ff54a6401a04781b00a3735 10000, fine_ff8081819ff54a6401a04781b00a3735 100000, fine_ff8081819ff54a6401a04781b00a3735 100001) =
    (false, true, true, false) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第四十五条　违反本条例第十六条第二款规定，畜禽养殖专业户、小作坊加工或者提供餐饮经营服务，未建设、使用相匹配的污水处理设施，且未采取其他有效的污水处理措施，造成污水未达标排放的，由市、县级人民政府确定的行政执法部门责令改正；拒不改正的，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff54ab801a0477fdc287797 := inBand 100000 1000000
theorem rule_ff8081819ff54ab801a0477fdc287797 (fen : Nat) :
    fine_ff8081819ff54ab801a0477fdc287797 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0477fdc287797 99999, fine_ff8081819ff54ab801a0477fdc287797 100000, fine_ff8081819ff54ab801a0477fdc287797 1000000, fine_ff8081819ff54ab801a0477fdc287797 1000001) =
    (false, true, true, false) := by decide

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文
第五十五条　行人违反本条例第三十二条规定，由公安机关交通管理部门责令改正或者恢复原状，并按照下列情形予以处罚：
（一）在机动车道或者非机动车道兜售物品、散发宣传品的，或者放任携带的宠物以及其他动物占用机动车道或者非机动车道的，处五十元的罚款；
（二）随意穿插机动车道的，或者不按交通信号灯指示通行的，或者钻爬、跨越、倚坐道路隔离设施的，处五十元的罚款；
（三）故意移动、涂改、损毁道路交通安全设施，造成危害后果，尚不构成犯罪的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebf662e624f07 := inBand 20000 100000
theorem rule_ff8080816eb1afb8016ebf662e624f07 (fen : Nat) :
    fine_ff8080816eb1afb8016ebf662e624f07 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf662e624f07 19999, fine_ff8080816eb1afb8016ebf662e624f07 20000, fine_ff8080816eb1afb8016ebf662e624f07 100000, fine_ff8080816eb1afb8016ebf662e624f07 100001) =
    (false, true, true, false) := by decide

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文
第三十八条　违反本条例规定，在城市饮用水水源一级、二级保护区建设畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为，并报经有批准权的人民政府批准，责令拆除或者关闭；对在饮用水水源二级保护区建设畜禽养殖场、养殖小区的，并处十万元以上三十万元以下的罚款；在饮用水水源一级保护区建设畜禽养殖场、养殖小区的，并处三十万元以上五十万元以下的罚款。
罚款区间 · 「三十万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a13ec712d16ca3 := inBand 30000000 50000000
theorem rule_ff8081819ff54a6401a13ec712d16ca3 (fen : Nat) :
    fine_ff8081819ff54a6401a13ec712d16ca3 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a6401a13ec712d16ca3 29999999, fine_ff8081819ff54a6401a13ec712d16ca3 30000000, fine_ff8081819ff54a6401a13ec712d16ca3 50000000, fine_ff8081819ff54a6401a13ec712d16ca3 50000001) =
    (false, true, true, false) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第四十一条　违反本条例第二十四条规定，施工单位在城镇建成区进行室内装饰装修作业，未采取扬尘污染防治措施或者采取的措施不符合要求的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令改正，情节严重的，处二千元以上一万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a0478162833729 := inBand 200000 1000000
theorem rule_ff8081819ff54a6401a0478162833729 (fen : Nat) :
    fine_ff8081819ff54a6401a0478162833729 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0478162833729 199999, fine_ff8081819ff54a6401a0478162833729 200000, fine_ff8081819ff54a6401a0478162833729 1000000, fine_ff8081819ff54a6401a0478162833729 1000001) =
    (false, true, true, false) := by decide

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文
第三十五条　违反本条例规定，有下列影响城镇市容和环境卫生行为之一的，由城市管理行政执法部门责令改正或者限期清除；拒不改正或者清除的，依法代为清除，其费用由违法行为人承担；情节严重或者造成严重后果的，并处五十元以上二百元以下罚款：
（一）随地吐痰、吐口香糖，随地便溺；
（二）乱扔烟蒂、纸屑、果皮、包装物等废弃物；
（三）在建（构）筑物临街外墙面晾晒、吊挂影响市容市貌的物品；
（四）在露天场所或者垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物；
（五）在城市道路、广场、公园、绿地、居住小区等公共区域焚烧香蜡、纸钱、冥币等祭祀物品。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8080817321d5560173506a50a01db8 := inBand 5000 20000
theorem rule_ff8080817321d5560173506a50a01db8 (fen : Nat) :
    fine_ff8080817321d5560173506a50a01db8 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080817321d5560173506a50a01db8 4999, fine_ff8080817321d5560173506a50a01db8 5000, fine_ff8080817321d5560173506a50a01db8 20000, fine_ff8080817321d5560173506a50a01db8 20001) =
    (false, true, true, false) := by decide

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文
第十四条　违反本条例第七条规定，在禁止燃放区域、地点和场所销售烟花爆竹的，由市、县级应急管理部门责令停止经营活动，没收经营的物品及违法所得，并处两万元以上十万元以下罚款。
罚款区间 · 「两万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a047817a3e3731 := inBand 2000000 10000000
theorem rule_ff8081819ff54a6401a047817a3e3731 (fen : Nat) :
    fine_ff8081819ff54a6401a047817a3e3731 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a047817a3e3731 1999999, fine_ff8081819ff54a6401a047817a3e3731 2000000, fine_ff8081819ff54a6401a047817a3e3731 10000000, fine_ff8081819ff54a6401a047817a3e3731 10000001) =
    (false, true, true, false) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第九条　经依法批准的石窟保护规划，市、县级人民政府文物行政主管部门应当自批准之日起二十个工作日内，在县级以上人民政府网站上长期公布，保障公民、法人和其他组织依法获取石窟保护规划信息。
期限余量 · 「自批准之日起二十个工作日内」
-/
def left_ff8080816eb1afb8016ebf5e79aa4e0f := remaining .workday 20
theorem rule_ff8080816eb1afb8016ebf5e79aa4e0f (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebf5e79aa4e0f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8080816eb1afb8016ebf5e79aa4e0f .workday 19, left_ff8080816eb1afb8016ebf5e79aa4e0f .workday 20, left_ff8080816eb1afb8016ebf5e79aa4e0f .workday 21, left_ff8080816eb1afb8016ebf5e79aa4e0f .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第五十一条　违反本条例规定，擅自改变不可移动红军文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰，明显改变文物原状，造成严重后果的，由市或者县级人民政府文物行政主管部门责令改正，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebf625d5e4e62 := inBand 5000000 50000000
theorem rule_ff8080816eb1afb8016ebf625d5e4e62 (fen : Nat) :
    fine_ff8080816eb1afb8016ebf625d5e4e62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf625d5e4e62 4999999, fine_ff8080816eb1afb8016ebf625d5e4e62 5000000, fine_ff8080816eb1afb8016ebf625d5e4e62 50000000, fine_ff8080816eb1afb8016ebf625d5e4e62 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric

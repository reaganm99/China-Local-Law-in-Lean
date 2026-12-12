import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第二十五条　被收容的依法登记的走失犬只，公安机关应当及时通知养犬人认领，养犬人应当自收到通知之日起三日内凭养犬登记证到犬只收容救助场所认领。
逾期不认领的走失犬只、流浪犬、养犬人送交的犬只和依法没收的犬只，经检疫合格的，可以由符合本条例规定条件的个人领养。
期限余量 · 「自收到通知之日起三日内」
-/
def left_ff8081817d2837d2017d36570fc33f08 := remaining .day 3
theorem rule_ff8081817d2837d2017d36570fc33f08 (used : Nat) :
    (∃ r : Int, left_ff8081817d2837d2017d36570fc33f08 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817d2837d2017d36570fc33f08 .day 2, left_ff8081817d2837d2017d36570fc33f08 .day 3, left_ff8081817d2837d2017d36570fc33f08 .day 4, left_ff8081817d2837d2017d36570fc33f08 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文
第五十七条　民政部门应当建立养老服务举报投诉机制，公布举报电话、信箱、电子邮箱等，受理有关养老服务的投诉和举报。
民政部门应当在接到举报、投诉之日起的十个工作日内核实处理，并将结果告知举报人、投诉人。
期限余量 · 「十个工作日内」
-/
def left_ff8081818c24df58018cafb96e4f08b3 := remaining .workday 10
theorem rule_ff8081818c24df58018cafb96e4f08b3 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018cafb96e4f08b3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818c24df58018cafb96e4f08b3 .workday 9, left_ff8081818c24df58018cafb96e4f08b3 .workday 10, left_ff8081818c24df58018cafb96e4f08b3 .workday 11, left_ff8081818c24df58018cafb96e4f08b3 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文
第二十二条　供水单位应当在营业场所公示用水办理程序、服务规范、收费项目和标准，并提供用水量、水价、水费以及相关事项的查询服务，用户对查询结果有异议的，供水单位应当自提出异议之日起三个工作日内予以处理并答复。
用户需要供水单位供水、停止用水、恢复用水、更名过户、调整用水量、变更用水类别、调整用水范围等，应当到供水单位办理相关手续。
期限余量 · 「自提出异议之日起三个工作日内」
-/
def left_ff8081818b6b8423018b6f72978f0e22 := remaining .workday 3
theorem rule_ff8081818b6b8423018b6f72978f0e22 (used : Nat) :
    (∃ r : Int, left_ff8081818b6b8423018b6f72978f0e22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818b6b8423018b6f72978f0e22 .workday 2, left_ff8081818b6b8423018b6f72978f0e22 .workday 3, left_ff8081818b6b8423018b6f72978f0e22 .workday 4, left_ff8081818b6b8423018b6f72978f0e22 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文
第三十七条　生产经营单位进行危险作业，未按照本条例规定将危险作业的相关票证、台账等书面记录建档备查并保存的，责令限期改正；逾期未改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081818364d9030183ea35db2f1223 := inBand 1000000 3000000
theorem rule_ff8081818364d9030183ea35db2f1223 (fen : Nat) :
    fine_ff8081818364d9030183ea35db2f1223 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818364d9030183ea35db2f1223 999999, fine_ff8081818364d9030183ea35db2f1223 1000000, fine_ff8081818364d9030183ea35db2f1223 3000000, fine_ff8081818364d9030183ea35db2f1223 3000001) =
    (false, true, true, false) := by decide

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文
第三十条　违反本条例规定，擅自侵占、移动、损毁山体保护界桩或者保护标识的，由自然资源和规划部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8080816fbc57c101703c4f3285530c := inBand 100000 1000000
theorem rule_ff8080816fbc57c101703c4f3285530c (fen : Nat) :
    fine_ff8080816fbc57c101703c4f3285530c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816fbc57c101703c4f3285530c 99999, fine_ff8080816fbc57c101703c4f3285530c 100000, fine_ff8080816fbc57c101703c4f3285530c 1000000, fine_ff8080816fbc57c101703c4f3285530c 1000001) =
    (false, true, true, false) := by decide

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文
第三十一条　区（市）住房城乡建设部门应当自收到危险房屋鉴定报告之日起三日内，向房屋使用安全责任人发出危险房屋治理通知，提出危险房屋处理意见，同时告知乡镇人民政府、街道办事处。
乡镇人民政府、街道办事处应当督促房屋使用安全责任人按照危险房屋治理通知要求采取解危措施。
期限余量 · 「自收到危险房屋鉴定报告之日起三日内」
-/
def left_ff808181862eda2a01863534b74f26a5 := remaining .day 3
theorem rule_ff808181862eda2a01863534b74f26a5 (used : Nat) :
    (∃ r : Int, left_ff808181862eda2a01863534b74f26a5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181862eda2a01863534b74f26a5 .day 2, left_ff808181862eda2a01863534b74f26a5 .day 3, left_ff808181862eda2a01863534b74f26a5 .day 4, left_ff808181862eda2a01863534b74f26a5 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文
第二十七条　市、沿海县（市、区）人民政府应当在严格保护区边界，埋设保护界桩、设立保护标识，加强保护管理。
任何单位和个人不得擅自侵占、移动和损毁海岸带保护界桩、保护标识。
违反前款规定，擅自侵占、移动和损毁海岸带保护界桩或者保护标识的，由自然资源和规划部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8080816fbc57c101703c5ac0a85339 := inBand 100000 1000000
theorem rule_ff8080816fbc57c101703c5ac0a85339 (fen : Nat) :
    fine_ff8080816fbc57c101703c5ac0a85339 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816fbc57c101703c5ac0a85339 99999, fine_ff8080816fbc57c101703c5ac0a85339 100000, fine_ff8080816fbc57c101703c5ac0a85339 1000000, fine_ff8080816fbc57c101703c5ac0a85339 1000001) =
    (false, true, true, false) := by decide

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文
第二十四条　违反本条例第十五条第一款、第二款规定的，由渔业行政主管部门责令改正，处二万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款，并责令停产停业整顿。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081817f214a63017f24df89a81fe8 := inBand 2000000 5000000
theorem rule_ff8081817f214a63017f24df89a81fe8 (fen : Nat) :
    fine_ff8081817f214a63017f24df89a81fe8 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081817f214a63017f24df89a81fe8 1999999, fine_ff8081817f214a63017f24df89a81fe8 2000000, fine_ff8081817f214a63017f24df89a81fe8 5000000, fine_ff8081817f214a63017f24df89a81fe8 5000001) =
    (false, true, true, false) := by decide

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文
第二十三条　设置入海排污口，应当依法进行科学论证，并依法报市人民政府生态环境部门备案。
生态环境部门应当在完成备案后十五个工作日内，将入海排污口设置情况通报自然资源和规划、海事、海洋发展和渔业等有关部门和海警机构、军队生态环境保护部门。
在自然保护地、重要渔业水域、海水浴场、生态保护红线区域及其他需要特别保护的区域，禁止新设工业排污口和城镇污水集中处理设施排污口；法律、行政法规另有规定的除外。已建的入海排污口，排放污染物超过国家和地方标准的，应当限期进行治理。
在前款区域周边新建排污口，应当保证区域内海洋生态环境不受排污影响。
期限余量 · 「十五个工作日内」
-/
def left_ff8081819ff54ab801a023d3ff8b5eea := remaining .workday 15
theorem rule_ff8081819ff54ab801a023d3ff8b5eea (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a023d3ff8b5eea .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819ff54ab801a023d3ff8b5eea .workday 14, left_ff8081819ff54ab801a023d3ff8b5eea .workday 15, left_ff8081819ff54ab801a023d3ff8b5eea .workday 16, left_ff8081819ff54ab801a023d3ff8b5eea .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文
第十八条　建设项目验收时，建设单位应当在竣工验收报告中载明海绵城市设施落实情况。未经验收或者验收不合格的，不得交付使用。
建设单位应当自建设项目竣工验收合格之日起十五日内，将竣工验收报告和其他相关文件报送备案机关备案。
建设单位应当在建设项目竣工验收合格后三个月内，将包括海绵城市设施建设的工程档案资料移交城建档案管理机构。档案资料缺失或者不符合要求的，应当限期补充。
期限余量 · 「自建设项目竣工验收合格之日起十五日内」
-/
def left_ff8081818b6b80c1018b6f6e0fdd0d81 := remaining .day 15
theorem rule_ff8081818b6b80c1018b6f6e0fdd0d81 (used : Nat) :
    (∃ r : Int, left_ff8081818b6b80c1018b6f6e0fdd0d81 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818b6b80c1018b6f6e0fdd0d81 .day 14, left_ff8081818b6b80c1018b6f6e0fdd0d81 .day 15, left_ff8081818b6b80c1018b6f6e0fdd0d81 .day 16, left_ff8081818b6b80c1018b6f6e0fdd0d81 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662
原文
第十六条　对违反本条例第十二条规定的，由应急管理部门责令停止非法经营活动，处二万元以上十万元以下的罚款，并没收烟花爆竹和违法所得。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081817e008c43017e0a71d8ac2662 := inBand 2000000 10000000
theorem rule_ff8081817e008c43017e0a71d8ac2662 (fen : Nat) :
    fine_ff8081817e008c43017e0a71d8ac2662 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817e008c43017e0a71d8ac2662 1999999, fine_ff8081817e008c43017e0a71d8ac2662 2000000, fine_ff8081817e008c43017e0a71d8ac2662 10000000, fine_ff8081817e008c43017e0a71d8ac2662 10000001) =
    (false, true, true, false) := by decide

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文
第三十五条　违反本条例规定，城市道路清扫、城市绿化、景观用水、洗车等有条件使用非常规水而使用公共供水管网水的，由城市节约用水主管部门责令限期改正，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff808181927f09310193f7b154b752a3 := inBand 300000 3000000
theorem rule_ff808181927f09310193f7b154b752a3 (fen : Nat) :
    fine_ff808181927f09310193f7b154b752a3 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff808181927f09310193f7b154b752a3 299999, fine_ff808181927f09310193f7b154b752a3 300000, fine_ff808181927f09310193f7b154b752a3 3000000, fine_ff808181927f09310193f7b154b752a3 3000001) =
    (false, true, true, false) := by decide

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文
第二十一条　违反本条例规定，在饮用水水源保护区内设置畜禽养殖场的，由生态环境部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a023d7058c5ef6 := inBand 10000000 50000000
theorem rule_ff8081819ff54ab801a023d7058c5ef6 (fen : Nat) :
    fine_ff8081819ff54ab801a023d7058c5ef6 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a023d7058c5ef6 9999999, fine_ff8081819ff54ab801a023d7058c5ef6 10000000, fine_ff8081819ff54ab801a023d7058c5ef6 50000000, fine_ff8081819ff54ab801a023d7058c5ef6 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
